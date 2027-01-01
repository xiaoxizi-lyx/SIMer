import 'package:clock/clock.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/auth_service.dart';
import '../services/platform_service.dart';

/// 离开应用多久后重新上锁。
enum LockTimeout {
  immediately(Duration.zero),
  seconds30(Duration(seconds: 30)),
  minute1(Duration(minutes: 1)),
  minutes5(Duration(minutes: 5));

  const LockTimeout(this.duration);
  final Duration duration;

  static LockTimeout fromName(String? name) => LockTimeout.values.firstWhere(
    (t) => t.name == name,
    orElse: () => LockTimeout.seconds30,
  );
}

/// 需要告知用户的一次性提示。
enum AuthNotice {
  /// 设备已移除锁屏，应用锁被自动关闭。
  lockDisabledNoCredentials,
}

/// 锁屏上显示的验证失败原因。
enum AuthError { lockedOut, failed }

/// 开关应用锁失败的原因。
enum LockToggleError { deviceNotSecure, authenticationFailed }

/// 应用锁与防窥保护。
///
/// - 冷启动时、以及离开应用超过 [lockTimeout] 后回来时要求验证身份；
/// - 本应用主动打开的系统界面（文件选择器、分享面板等）期间不会触发上锁，
///   见 [withoutAutoLock]；
/// - 查询验证能力出错时保持锁定（失败即锁定），只有设备确实没有任何锁屏方式时
///   才自动关闭应用锁，并通过 [notice] 告知用户。
class AuthProvider extends ChangeNotifier {
  AuthProvider({AuthBackend? backend})
    : _backend = backend ?? LocalAuthBackend();

  static const String _lockEnabledKey = 'app_lock_enabled';
  static const String _lockTimeoutKey = 'app_lock_timeout';
  static const String _privacyKey = 'privacy_protection_enabled';
  static const String _maskKey = 'mask_sensitive_info';

  final AuthBackend _backend;

  bool _lockEnabled = false;
  bool _locked = false;
  bool _authenticating = false;
  bool _deviceSecure = false;
  bool _privacyProtection = true;
  bool _maskSensitiveInfo = true;
  LockTimeout _lockTimeout = LockTimeout.seconds30;
  AuthError? _lastError;
  AuthNotice? _notice;
  DateTime? _backgroundedAt;
  int _suspendDepth = 0;

  bool get lockEnabled => _lockEnabled;

  /// 当前是否需要显示锁屏。
  bool get isLocked => _lockEnabled && _locked;
  bool get isAuthenticating => _authenticating;

  /// 设备是否设置了锁屏密码或生物识别（可以开启应用锁）。
  bool get deviceSecure => _deviceSecure;
  LockTimeout get lockTimeout => _lockTimeout;
  bool get privacyProtection => _privacyProtection;

  /// 卡片上的 ICCID、激活码与确认码是否默认打码显示。
  bool get maskSensitiveInfo => _maskSensitiveInfo;

  /// 最近一次验证失败的原因（显示在锁屏上）。
  AuthError? get lastError => _lastError;

  /// 需要告知用户的一次性提示（例如应用锁被自动关闭）。
  AuthNotice? get notice => _notice;

  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    _lockEnabled = prefs.getBool(_lockEnabledKey) ?? false;
    _lockTimeout = LockTimeout.fromName(prefs.getString(_lockTimeoutKey));
    _privacyProtection = prefs.getBool(_privacyKey) ?? true;
    _maskSensitiveInfo = prefs.getBool(_maskKey) ?? true;

    final availability = await _backend.availability();
    // 查询失败时不能断定设备没有锁屏。应用锁已开启说明此前可以验证身份。
    if (availability != AuthAvailability.error) {
      _deviceSecure = availability == AuthAvailability.available;
    } else if (_lockEnabled) {
      _deviceSecure = true;
    }
    if (_lockEnabled) {
      if (availability == AuthAvailability.notConfigured) {
        // 设备已移除锁屏（移除时系统本身要求验证原密码），无法再验证身份
        _lockEnabled = false;
        await prefs.setBool(_lockEnabledKey, false);
        _notice = AuthNotice.lockDisabledNoCredentials;
      } else {
        // 可用或查询出错都保持锁定；出错时锁屏上可重试
        _locked = true;
      }
    }
    await PlatformService.setPrivacyProtection(enabled: _privacyProtection);
    notifyListeners();
  }

  /// 验证身份以解锁。返回是否已解锁。[prompt] 是系统验证对话框中的文字。
  Future<bool> authenticate(AuthPrompt prompt) async {
    if (!_lockEnabled) {
      _locked = false;
      notifyListeners();
      return true;
    }
    if (_authenticating) return false;
    _authenticating = true;
    _lastError = null;
    notifyListeners();
    try {
      final result = await _backend.authenticate(prompt);
      switch (result) {
        case AuthResult.success:
          _locked = false;
        case AuthResult.cancelled:
          break;
        case AuthResult.noCredentials:
          // 运行期间设备移除了锁屏：与启动时的处理一致
          _lockEnabled = false;
          _locked = false;
          _notice = AuthNotice.lockDisabledNoCredentials;
          await _savePref((p) => p.setBool(_lockEnabledKey, false));
        case AuthResult.lockedOut:
          _lastError = AuthError.lockedOut;
        case AuthResult.failed:
          _lastError = AuthError.failed;
      }
      return !isLocked;
    } finally {
      _authenticating = false;
      _backgroundedAt = null;
      notifyListeners();
    }
  }

  /// 开启或关闭应用锁（两种操作都需要先验证身份）。返回失败原因；成功或用户取消时为 null。
  Future<LockToggleError?> setLockEnabled(
    bool enabled,
    AuthPrompt prompt,
  ) async {
    if (_lockEnabled == enabled) return null;
    final availability = await _backend.availability();
    // 查询失败时不要把设备标成“未设置锁屏”，否则设置页会给出错误提示。
    if (availability != AuthAvailability.error) {
      _deviceSecure = availability == AuthAvailability.available;
    }
    if (enabled && availability == AuthAvailability.notConfigured) {
      notifyListeners();
      return LockToggleError.deviceNotSecure;
    }
    // 开启或关闭时，只要设备不是明确未设置锁屏，就先验证身份。
    // 查询失败时也发起验证，避免把“查不到”说成“需要先设置锁屏”。
    final mustAuthenticate = availability != AuthAvailability.notConfigured;
    if (mustAuthenticate) {
      _authenticating = true;
      notifyListeners();
      AuthResult result;
      try {
        result = await _backend.authenticate(prompt);
      } on Exception {
        result = AuthResult.failed;
      } finally {
        _authenticating = false;
        _backgroundedAt = null;
        notifyListeners();
      }
      if (result != AuthResult.success) {
        notifyListeners();
        return result == AuthResult.cancelled
            ? null
            : LockToggleError.authenticationFailed;
      }
    }
    _lockEnabled = enabled;
    _locked = false;
    if (enabled) _deviceSecure = true;
    notifyListeners();
    await _savePref((p) => p.setBool(_lockEnabledKey, enabled));
    return null;
  }

  Future<void> setLockTimeout(LockTimeout timeout) async {
    if (_lockTimeout == timeout) return;
    _lockTimeout = timeout;
    notifyListeners();
    await _savePref((p) => p.setString(_lockTimeoutKey, timeout.name));
  }

  Future<void> setPrivacyProtection(bool enabled) async {
    if (_privacyProtection == enabled) return;
    _privacyProtection = enabled;
    notifyListeners();
    await PlatformService.setPrivacyProtection(enabled: enabled);
    await _savePref((p) => p.setBool(_privacyKey, enabled));
  }

  Future<void> setMaskSensitiveInfo(bool enabled) async {
    if (_maskSensitiveInfo == enabled) return;
    _maskSensitiveInfo = enabled;
    notifyListeners();
    await _savePref((p) => p.setBool(_maskKey, enabled));
  }

  void dismissNotice() {
    if (_notice == null) return;
    _notice = null;
    notifyListeners();
  }

  /// 应用生命周期变化（由 AppLockGate 转发）。
  void handleLifecycle(AppLifecycleState state) {
    if (!_lockEnabled || _authenticating || _suspendDepth > 0) return;
    switch (state) {
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
        _backgroundedAt ??= clock.now();
        if (_lockTimeout == LockTimeout.immediately && !_locked) {
          _locked = true;
          notifyListeners();
        }
      case AppLifecycleState.resumed:
        final since = _backgroundedAt;
        _backgroundedAt = null;
        if (since != null &&
            !_locked &&
            clock.now().difference(since) >= _lockTimeout.duration) {
          _locked = true;
          notifyListeners();
        }
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
        break;
    }
  }

  /// 执行由本应用主动打开系统界面的操作（文件选择、分享、相册等），期间不自动上锁。
  Future<T> withoutAutoLock<T>(Future<T> Function() action) async {
    _suspendDepth++;
    try {
      return await action();
    } finally {
      _suspendDepth--;
      _backgroundedAt = null;
    }
  }

  static Future<void> _savePref(
    Future<bool> Function(SharedPreferences prefs) write,
  ) async {
    await write(await SharedPreferences.getInstance());
  }
}
