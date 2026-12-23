import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:simer/data/carriers.dart';
import 'package:simer/data/countries.dart';
import 'package:simer/database/database_helper.dart';
import 'package:simer/l10n/l10n.dart';
import 'package:simer/providers/locale_provider.dart';

import '../support/l10n.dart';

void main() {
  group('界面语言', () {
    test('跟随系统：匹配简繁中文、英文、日文、韩文，未支持语言回退英文', () {
      Locale resolve(List<Locale> preferred) =>
          LocaleProvider.resolve(preferred);

      // 简体中文
      final zhCn = resolve(const [Locale('zh', 'CN')]);
      expect(zhCn.languageCode, 'zh');
      expect(zhCn.scriptCode, isNull);
      final zhHansHk = resolve(const [
        Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hans',
          countryCode: 'HK',
        ),
      ]);
      expect(zhHansHk.languageCode, 'zh');
      expect(zhHansHk.scriptCode, isNull);

      // 繁体中文（带 Hant 子标签，以及仅带 TW / HK / MO 地区码）
      for (final locale in const [
        Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hant',
          countryCode: 'TW',
        ),
        Locale('zh', 'TW'),
        Locale('zh', 'HK'),
        Locale('zh', 'MO'),
      ]) {
        final resolved = resolve([locale]);
        expect(resolved.languageCode, 'zh', reason: '$locale');
        expect(resolved.scriptCode, 'Hant', reason: '$locale');
      }

      // 英文、日文、韩文
      expect(resolve(const [Locale('en', 'GB')]).languageCode, 'en');
      expect(resolve(const [Locale('ja', 'JP')]).languageCode, 'ja');
      expect(resolve(const [Locale('ko', 'KR')]).languageCode, 'ko');

      // 首选简体中文、次选繁体中文时保持简体中文（反之亦然），且显式脚本优先于地区码
      for (final first in const [
        Locale('zh', 'CN'),
        Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hans',
          countryCode: 'CN',
        ),
      ]) {
        final result = resolve([first, const Locale('zh', 'TW')]);
        expect(
          lookupAppLocalizations(result).settingsTitle,
          '设置',
          reason: '首选 $first 次选 zh_TW，实际选择了 $result',
        );
      }
      expect(
        lookupAppLocalizations(
          resolve(const [Locale('zh', 'TW'), Locale('zh', 'CN')]),
        ).settingsTitle,
        '設定',
      );
      expect(
        lookupAppLocalizations(
          resolve(const [
            Locale.fromSubtags(
              languageCode: 'zh',
              scriptCode: 'Hant',
              countryCode: 'CN',
            ),
          ]),
        ).settingsTitle,
        '設定',
      );

      // 首选语言不受支持时，按系统语言列表中的下一种支持语言选择；均不支持时回退英文
      expect(
        resolve(const [Locale('fr', 'FR'), Locale('ko', 'KR')]).languageCode,
        'ko',
      );
      expect(resolve(const [Locale('fr', 'FR')]).languageCode, 'en');
    });

    test('所有 ARB 文件的文案条目与占位符一一对应', () {
      Map<String, dynamic> loadArb(String path) =>
          jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

      Set<String> keys(Map<String, dynamic> arb) =>
          arb.keys.where((k) => !k.startsWith('@')).toSet();

      Set<String> placeholdersOf(Map<String, dynamic> template, String key) {
        final meta = template['@$key'];
        if (meta is! Map<String, dynamic>) return const {};
        final placeholders = meta['placeholders'];
        if (placeholders is! Map<String, dynamic>) return const {};
        return placeholders.keys.toSet();
      }

      final template = loadArb('lib/l10n/app_zh.arb');
      final templateKeys = keys(template);

      for (final path in const [
        'lib/l10n/app_zh_Hant.arb',
        'lib/l10n/app_en.arb',
        'lib/l10n/app_ja.arb',
        'lib/l10n/app_ko.arb',
      ]) {
        final arb = loadArb(path);
        expect(keys(arb), templateKeys, reason: path);
        for (final key in templateKeys) {
          final value = arb[key] as String;
          expect(value.trim(), isNotEmpty, reason: '$path:$key');
          for (final ph in placeholdersOf(template, key)) {
            expect(value, contains('{$ph'), reason: '$path:$key 缺少占位符 {$ph}');
          }
        }
      }
    });

    test('各支持语言的日期格式化均可正常工作', () async {
      await initializeDateFormatting();
      final sample = DateTime(2026, 12, 22);
      for (final l in [zh, zhHant, en, ja, ko]) {
        expect(DateFormat.yMd(l.localeName).format(sample), isNotEmpty);
      }
    });
  });

  group('数据的本地化名称', () {
    test('国家/地区名称随五种语言变化，未收录的代码原样显示', () {
      expect(CountryData.name('GB', 'zh'), '英国');
      expect(CountryData.name('GB', 'zh_Hant'), '英國');
      expect(CountryData.name('GB', 'en'), 'United Kingdom');
      expect(CountryData.name('GB', 'ja'), 'イギリス');
      expect(CountryData.name('GB', 'ko'), '영국');
      expect(CountryData.name('HK', 'en'), 'Hong Kong, China');
      expect(CountryData.name('XX', 'en'), 'XX');

      expect(CountryData.countriesZhHant.keys, CountryData.countries.keys);
      expect(CountryData.countriesEn.keys, CountryData.countries.keys);
      expect(CountryData.countriesJa.keys, CountryData.countries.keys);
      expect(CountryData.countriesKo.keys, CountryData.countries.keys);
    });

    test('国家搜索同时匹配代码与五种语言名称', () {
      expect(CountryData.search('英国'), ['GB']);
      expect(CountryData.search('英國'), ['GB']);
      expect(CountryData.search('kingdom'), ['GB']);
      expect(CountryData.search('イギリス'), ['GB']);
      expect(CountryData.search('영국'), ['GB']);
      expect(CountryData.search('gb'), contains('GB'));
    });

    test('预置运营商按界面语言显示对应名称，自定义运营商保持原样', () {
      String name(String? code, String stored, String lang) =>
          CarrierData.displayName(
            carrierCode: code,
            storedName: stored,
            languageCode: lang,
          );
      expect(name('cmcc', '中国移动', 'zh'), '中国移动');
      expect(name('cmcc', '中国移动', 'zh_Hant'), '中國移動');
      expect(name('cmcc', '中国移动', 'en'), 'China Mobile');
      expect(name('cht', '中华电信', 'zh_Hant'), '中華電信');
      expect(name('docomo', 'NTT Docomo', 'ja'), 'NTTドコモ');
      expect(name('softbank', 'SoftBank', 'ja'), 'ソフトバンク');
      expect(name('skt', 'SK Telecom', 'ko'), 'SK텔레콤');
      expect(name(null, '我的物联网卡', 'en'), '我的物联网卡');
      expect(name('custom_1', 'Lyca', 'ja'), 'Lyca');
    });
  });

  test('导入结果摘要按五种语言生成', () {
    const result = ImportResult(
      importedCards: 1,
      overwrittenCards: 0,
      skippedCards: 2,
      importedTags: 3,
    );
    expect(result.summary(zh), '导入完成：新增 1 张卡片，跳过 2 张重复卡片，新增 3 个标签');
    expect(result.summary(zhHant), '匯入完成：新增 1 張卡片，略過 2 張重複卡片，新增 3 個標籤');
    expect(
      result.summary(en),
      'Import complete: 1 card added, 2 duplicates skipped, 3 tags added',
    );
    expect(result.summary(ja), 'インポート完了：1枚のカードを追加、重複2枚をスキップ、3個のタグを追加');
    expect(result.summary(ko), '가져오기 완료: 카드 1개 추가, 중복 2개 건너뜀, 태그 3개 추가');
  });

  test('Android 自适应图标、单色主题图标与分层 SVG 资源齐全', () {
    for (final adaptive in const [
      'android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml',
      'android/app/src/main/res/mipmap-anydpi-v26/ic_launcher_round.xml',
    ]) {
      final xml = File(adaptive).readAsStringSync();
      expect(xml, contains('<adaptive-icon'));
      expect(xml, contains('@drawable/ic_launcher_background'));
      expect(xml, contains('@drawable/ic_launcher_foreground'));
      expect(
        xml,
        contains(
          '<monochrome android:drawable="@drawable/ic_launcher_monochrome"',
        ),
      );
    }

    for (final vector in const [
      'android/app/src/main/res/drawable/ic_launcher_background.xml',
      'android/app/src/main/res/drawable/ic_launcher_foreground.xml',
      'android/app/src/main/res/drawable/ic_launcher_monochrome.xml',
      'android/app/src/main/res/drawable/ic_notification.xml',
    ]) {
      expect(File(vector).readAsStringSync(), contains('<vector'));
    }

    expect(
      File('android/app/src/main/res/raw/keep.xml').readAsStringSync(),
      contains('@drawable/ic_notification'),
    );

    for (final svg in const [
      'docs/images/SIMer.svg',
      'docs/images/icon_background.svg',
      'docs/images/icon_foreground.svg',
      'docs/images/icon_monochrome.svg',
    ]) {
      expect(File(svg).readAsStringSync(), contains('<svg'));
    }
  });
}
