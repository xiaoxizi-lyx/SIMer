import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';

/// 界面语言设置。
enum AppLanguage {
  system,
  zh,
  zhHant,
  en,
  ja,
  ko;

  /// 固定选择的语言；跟随系统时为 null。
  Locale? get locale => switch (this) {
    AppLanguage.system => null,
    AppLanguage.zh => const Locale('zh'),
    AppLanguage.zhHant => const Locale.fromSubtags(
      languageCode: 'zh',
      scriptCode: 'Hant',
    ),
    AppLanguage.en => const Locale('en'),
    AppLanguage.ja => const Locale('ja'),
    AppLanguage.ko => const Locale('ko'),
  };

  /// 语言选项中显示的名称：各语言用自己的文字书写，与当前界面语言无关。
  String? get nativeName => switch (this) {
    AppLanguage.system => null,
    AppLanguage.zh => '简体中文',
    AppLanguage.zhHant => '繁體中文',
    AppLanguage.en => 'English',
    AppLanguage.ja => '日本語',
    AppLanguage.ko => '한국어',
  };

  static AppLanguage fromName(String? name) => AppLanguage.values.firstWhere(
    (l) => l.name == name,
    orElse: () => AppLanguage.system,
  );
}

/// 界面语言：跟随系统，或固定为简体中文 / 繁體中文 / English / 日本語 / 한국어。
///
/// 跟随系统时：按系统语言列表匹配支持的语言（`zh_TW`、`zh_HK`、`zh_MO` 匹配繁體中文），
/// 均不支持时回退为英文。
class LocaleProvider extends ChangeNotifier with WidgetsBindingObserver {
  LocaleProvider() {
    WidgetsBinding.instance.addObserver(this);
  }

  static const String _key = 'app_language';
  static const Set<String> _traditionalChineseRegions = {'TW', 'HK', 'MO'};

  AppLanguage _language = AppLanguage.system;

  AppLanguage get language => _language;

  /// 传给 `MaterialApp.locale`；跟随系统时为 null。
  Locale? get locale => _language.locale;

  /// 实际使用的界面语言。
  Locale get effectiveLocale =>
      _language.locale ?? resolve(PlatformDispatcher.instance.locales);

  /// 当前界面语言的文案，用于没有 BuildContext 的地方（例如预约通知）。
  AppLocalizations get strings => lookupAppLocalizations(effectiveLocale);

  // 先映射到应用支持的语言标识，避免次选的脚本精确匹配覆盖首选的同语言匹配。
  static Locale _normalize(Locale locale) {
    if (locale.languageCode == 'zh' &&
        (locale.scriptCode == 'Hant' ||
            (locale.scriptCode == null &&
                _traditionalChineseRegions.contains(locale.countryCode)))) {
      return const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant');
    }
    return Locale(locale.languageCode);
  }

  /// 按系统的语言偏好列表选出支持的语言（显式脚本优先于地区码，未带文字子标签的港澳台地区归一为 `zh_Hant`）。
  static Locale resolve(List<Locale> preferred) => basicLocaleListResolution(
    preferred.map(_normalize).toList(),
    AppLocalizations.supportedLocales,
  );

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _language = AppLanguage.fromName(prefs.getString(_key));
    notifyListeners();
  }

  Future<void> setLanguage(AppLanguage language) async {
    if (_language == language) return;
    _language = language;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, language.name);
  }

  @override
  void didChangeLocales(List<Locale>? locales) {
    // 跟随系统时，系统语言变化会改变界面语言（预约的通知文案也需要更新）
    if (_language == AppLanguage.system) notifyListeners();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
