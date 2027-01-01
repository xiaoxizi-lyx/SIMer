import 'package:flutter_test/flutter_test.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart';
import 'package:simer/services/auth_service.dart';

import '../support/l10n.dart';

class _RecordingAuth extends Fake implements LocalAuthentication {
  late String reason;
  late AndroidAuthMessages messages;

  @override
  Future<bool> authenticate({
    required String localizedReason,
    Iterable<AuthMessages> authMessages = const [],
    bool biometricOnly = false,
    bool sensitiveTransaction = true,
    bool persistAcrossBackgrounding = false,
  }) async {
    reason = localizedReason;
    messages = authMessages.whereType<AndroidAuthMessages>().single;
    return true;
  }
}

void main() {
  test('系统验证对话框的文字全部来自 AuthPrompt，不回退到插件的英文默认值', () async {
    final auth = _RecordingAuth();

    final result = await LocalAuthBackend(auth).authenticate(testPrompt);

    expect(result, AuthResult.success);
    expect(auth.reason, testPrompt.reason);
    final defaults = const AndroidAuthMessages().args;
    final untranslated = {
      for (final MapEntry(:key, :value) in auth.messages.args.entries)
        if (value == defaults[key]) key: value,
    };
    expect(untranslated, isEmpty);
  });
}
