import 'dart:ui';

/// 预置运营商模型
class Carrier {
  final String code; // 内部唯一标识，如 "cmcc"
  final String name; // 规范名称（保存在卡片中），如 "中国移动"
  final String? nameZhHant; // 繁体中文界面使用的名称；为空时回退到 name
  final String? nameEn; // 英文界面使用的名称；为空时与 name 相同
  final String? nameJa; // 日文界面使用的名称；为空时回退到 nameEn ?? name
  final String? nameKo; // 韩文界面使用的名称；为空时回退到 nameEn ?? name
  final String countryCode; // ISO 3166-1 alpha-2，如 "CN"
  final Color themeColor; // 运营商主题色

  const Carrier({
    required this.code,
    required this.name,
    this.nameZhHant,
    this.nameEn,
    this.nameJa,
    this.nameKo,
    required this.countryCode,
    required this.themeColor,
  });

  /// 按界面语言标识（如 `zh`、`zh_Hant`、`en`、`ja`、`ko`）显示的名称。
  String localizedName(String localeName) {
    if (localeName.startsWith('zh_Hant') ||
        localeName.startsWith('zh-Hant') ||
        localeName == 'zh_TW' ||
        localeName == 'zh_HK' ||
        localeName == 'zh_MO') {
      return nameZhHant ?? name;
    }
    if (localeName.startsWith('zh')) return name;
    if (localeName.startsWith('ja')) return nameJa ?? nameEn ?? name;
    if (localeName.startsWith('ko')) return nameKo ?? nameEn ?? name;
    return nameEn ?? name;
  }

  /// 模糊检索与自定义名称判重共用的全部语言名称（内部代码仅用于检索）。
  List<String> get _names => [name, ?nameZhHant, ?nameEn, ?nameJa, ?nameKo];

  /// 各语言名称中是否包含与 [lowerQuery] 完全一致的条目（调用方需传入已转小写的关键词）。
  bool hasExactName(String lowerQuery) =>
      _names.any((value) => value.toLowerCase() == lowerQuery);

  /// 搜索匹配（代码与各语言名称，调用方需传入已转小写的关键词）。
  bool matchesSearch(String lowerQuery) =>
      code.toLowerCase().contains(lowerQuery) ||
      _names.any((value) => value.toLowerCase().contains(lowerQuery));

  @override
  String toString() => 'Carrier($code: $name)';
}

/// 运营商选择结果：预置运营商，或用户输入的自定义名称。
sealed class CarrierChoice {
  const CarrierChoice();
}

class PresetCarrierChoice extends CarrierChoice {
  const PresetCarrierChoice(this.carrier);
  final Carrier carrier;
}

class CustomCarrierChoice extends CarrierChoice {
  const CustomCarrierChoice(this.name);
  final String name;
}
