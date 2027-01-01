import 'package:clock/clock.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simer/providers/auth_provider.dart';
import 'package:simer/services/auth_service.dart';

import '../support/l10n.dart';

class FakeAuthBackend implements AuthBackend {
  AuthAvailability availabilityResult = AuthAvailability.available;
  AuthResult authResult = AuthResult.success;
  int authCalls = 0;
  bool throwOnAuthenticate = false;

  @override
  Future<AuthAvailability> availability() async => availabilityResult;

  @override
  Future<AuthResult> authenticate(AuthPrompt prompt) async {
    authCalls++;
    if (throwOnAuthenticate) {
      throw Exception('platform channel failed');
    }
    return authResult;
  }
}

Future<AuthProvider> _provider(
  FakeAuthBackend backend, {
  bool lockEnabled = true,
  String timeout = 'seconds30',
}) async {
  SharedPreferences.setMockInitialValues({
    'app_lock_enabled': lockEnabled,
    'app_lock_timeout': timeout,
  });
  final provider = AuthProvider(backend: backend);
  await provider.initialize();
  return provider;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('冷启动时锁定，验证成功后解锁', () async {
    final backend = FakeAuthBackend();
    final auth = await _provider(backend);
    expect(auth.isLocked, isTrue);
    expect(await auth.authenticate(testPrompt), isTrue);
    expect(auth.isLocked, isFalse);
  });

  test('查询验证能力出错时保持锁定（失败即锁定）', () async {
    final backend = FakeAuthBackend()
      ..availabilityResult = AuthAvailability.error;
    final auth = await _provider(backend);
    expect(auth.isLocked, isTrue);
    expect(auth.deviceSecure, isTrue);
  });

  test('查询验证能力出错时开启应用锁仍需通过身份验证', () async {
    final backend = FakeAuthBackend()
      ..availabilityResult = AuthAvailability.error
      ..authResult = AuthResult.failed;
    final auth = await _provider(backend, lockEnabled: false);
    expect(
      await auth.setLockEnabled(true, testPrompt),
      LockToggleError.authenticationFailed,
    );
    expect(auth.lockEnabled, isFalse);
    expect(backend.authCalls, 1);

    backend.authResult = AuthResult.success;
    expect(await auth.setLockEnabled(true, testPrompt), isNull);
    expect(auth.lockEnabled, isTrue);
    expect(auth.deviceSecure, isTrue);
  });

  test('设备移除了锁屏时自动关闭应用锁并给出提示', () async {
    final backend = FakeAuthBackend()
      ..availabilityResult = AuthAvailability.notConfigured;
    final auth = await _provider(backend);
    expect(auth.lockEnabled, isFalse);
    expect(auth.isLocked, isFalse);
    expect(auth.notice, isNotNull);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('app_lock_enabled'), isFalse);
  });

  test('离开应用超过设定时长才重新上锁', () async {
    final backend = FakeAuthBackend();
    final auth = await _provider(backend);
    await auth.authenticate(testPrompt);

    var now = DateTime(2026, 11, 6, 12);
    await withClock(Clock(() => now), () async {
      auth.handleLifecycle(AppLifecycleState.paused);
      now = now.add(const Duration(seconds: 10));
      auth.handleLifecycle(AppLifecycleState.resumed);
      expect(auth.isLocked, isFalse, reason: '10 秒 < 30 秒');

      auth.handleLifecycle(AppLifecycleState.hidden);
      now = now.add(const Duration(seconds: 31));
      auth.handleLifecycle(AppLifecycleState.resumed);
      expect(auth.isLocked, isTrue);
    });
  });

  test('「立即」模式在进入后台时就上锁', () async {
    final auth = await _provider(FakeAuthBackend(), timeout: 'immediately');
    await auth.authenticate(testPrompt);
    auth.handleLifecycle(AppLifecycleState.paused);
    expect(auth.isLocked, isTrue);
  });

  test('本应用打开的外部界面（文件选择、分享等）期间不上锁', () async {
    final auth = await _provider(FakeAuthBackend(), timeout: 'immediately');
    await auth.authenticate(testPrompt);
    await auth.withoutAutoLock(() async {
      auth
        ..handleLifecycle(AppLifecycleState.paused)
        ..handleLifecycle(AppLifecycleState.resumed);
    });
    expect(auth.isLocked, isFalse);
  });

  test('关闭应用锁需要先通过身份验证', () async {
    final backend = FakeAuthBackend();
    final auth = await _provider(backend);
    await auth.authenticate(testPrompt);
    backend
      ..authCalls = 0
      ..authResult = AuthResult.failed;
    expect(
      await auth.setLockEnabled(false, testPrompt),
      LockToggleError.authenticationFailed,
    );
    expect(auth.lockEnabled, isTrue);
    expect(backend.authCalls, 1);

    backend.authResult = AuthResult.success;
    expect(await auth.setLockEnabled(false, testPrompt), isNull);
    expect(auth.lockEnabled, isFalse);
  });

  test('查询验证能力出错时关闭应用锁仍需通过身份验证', () async {
    final backend = FakeAuthBackend();
    final auth = await _provider(backend);
    await auth.authenticate(testPrompt);
    backend
      ..availabilityResult = AuthAvailability.error
      ..authResult = AuthResult.failed
      ..authCalls = 0;
    expect(
      await auth.setLockEnabled(false, testPrompt),
      LockToggleError.authenticationFailed,
    );
    expect(auth.lockEnabled, isTrue);
    expect(auth.deviceSecure, isTrue);
    expect(backend.authCalls, 1);

    backend.authResult = AuthResult.success;
    expect(await auth.setLockEnabled(false, testPrompt), isNull);
    expect(auth.lockEnabled, isFalse);
  });

  test('关闭应用锁时验证接口抛错会提示失败，且开关不会卡住', () async {
    final backend = FakeAuthBackend();
    final auth = await _provider(backend);
    await auth.authenticate(testPrompt);
    backend
      ..availabilityResult = AuthAvailability.error
      ..throwOnAuthenticate = true
      ..authCalls = 0;
    expect(
      await auth.setLockEnabled(false, testPrompt),
      LockToggleError.authenticationFailed,
    );
    expect(auth.lockEnabled, isTrue);
    expect(auth.isAuthenticating, isFalse);
    expect(backend.authCalls, 1);
  });

  test('开启应用锁需要设备已设置锁屏并通过一次验证', () async {
    final backend = FakeAuthBackend()
      ..availabilityResult = AuthAvailability.notConfigured;
    final auth = await _provider(backend, lockEnabled: false);
    expect(await auth.setLockEnabled(true, testPrompt), isNotNull);
    expect(auth.lockEnabled, isFalse);

    backend
      ..availabilityResult = AuthAvailability.available
      ..authResult = AuthResult.failed;
    expect(await auth.setLockEnabled(true, testPrompt), isNotNull);
    expect(auth.lockEnabled, isFalse);

    backend.authResult = AuthResult.success;
    expect(await auth.setLockEnabled(true, testPrompt), isNull);
    expect(auth.lockEnabled, isTrue);
  });

  test('「隐藏敏感信息」默认开启，并保存用户的选择', () async {
    final auth = await _provider(FakeAuthBackend(), lockEnabled: false);
    expect(auth.maskSensitiveInfo, isTrue);

    await auth.setMaskSensitiveInfo(false);
    expect(auth.maskSensitiveInfo, isFalse);

    final reloaded = AuthProvider(backend: FakeAuthBackend());
    await reloaded.initialize();
    expect(reloaded.maskSensitiveInfo, isFalse);
  });
}
