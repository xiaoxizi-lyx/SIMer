import 'package:flutter/material.dart';
import 'package:simer/l10n/app_localizations.dart';
import 'package:simer/providers/locale_provider.dart';
import 'package:simer/services/auth_service.dart';

/// 各支持语言的界面文案（不依赖 BuildContext）。
final AppLocalizations zh = lookupAppLocalizations(const Locale('zh'));
final AppLocalizations zhHant = lookupAppLocalizations(
  const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
);
final AppLocalizations en = lookupAppLocalizations(const Locale('en'));
final AppLocalizations ja = lookupAppLocalizations(const Locale('ja'));
final AppLocalizations ko = lookupAppLocalizations(const Locale('ko'));

/// 测试中传给身份验证的对话框文字。
const AuthPrompt testPrompt = AuthPrompt(
  title: 'title',
  hint: 'hint',
  reason: 'reason',
  cancel: 'cancel',
);

/// 带本地化的 MaterialApp；默认简体中文界面。
Widget localizedApp({
  required Widget home,
  Locale locale = const Locale('zh'),
}) => MaterialApp(
  locale: locale,
  localeListResolutionCallback: (locales, _) =>
      LocaleProvider.resolve(locales ?? const []),
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: home,
);
