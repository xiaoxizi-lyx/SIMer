import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:simer/l10n/app_localizations.dart';
import 'package:simer/models/carrier.dart';
import 'package:simer/providers/locale_provider.dart';
import 'package:simer/screens/sim_form/sim_form_draft.dart';
import 'package:simer/theme/app_theme.dart';
import 'package:simer/widgets/carrier_picker_sheet.dart';

Widget _app(Locale locale, Widget body) => MaterialApp(
  theme: AppTheme.light,
  locale: locale,
  localeListResolutionCallback: (locales, _) =>
      LocaleProvider.resolve(locales ?? const []),
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: Scaffold(body: body),
);

void main() {
  for (final (lang, name, expectedCode, expectedCountry) in [
    (AppLanguage.ja, 'NTTドコモ', 'docomo', 'JP'),
    (AppLanguage.ko, 'SK텔레콤', 'skt', 'KR'),
    (AppLanguage.zhHant, '中華電信', 'cht', 'TW'),
  ]) {
    testWidgets('完整输入预置名称 $name 并提交时不应创建自定义运营商', (tester) async {
      final draft = SimFormDraft.create(usedColors: {});
      addTearDown(draft.dispose);
      CarrierChoice? picked;

      await tester.pumpWidget(
        _app(
          lang.locale!,
          Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                final choice = await CarrierPickerSheet.show(
                  context,
                  countryCode: draft.countryCode,
                );
                picked = choice;
                if (choice != null) draft.chooseCarrier(choice);
              },
              child: const Text('Open'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), name);
      await tester.pumpAndSettle();

      final l = lookupAppLocalizations(lang.locale!);
      expect(find.widgetWithText(ListTile, name), findsOneWidget);
      expect(find.text(l.carrierPickerUseCustom(name)), findsNothing);

      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(
        picked,
        isNot(isA<CustomCarrierChoice>()),
        reason:
            '提交后 carrierCode=${draft.carrierCode}, countryCode=${draft.countryCode}, name=${draft.carrierName}',
      );

      // 点选列表中的预置项应正确填入 carrierCode 和 countryCode
      await tester.tap(find.widgetWithText(ListTile, name));
      await tester.pumpAndSettle();
      expect(picked, isA<PresetCarrierChoice>());
      expect(draft.carrierCode, expectedCode);
      expect(draft.countryCode, expectedCountry);
    });
  }

  testWidgets('输入非预置运营商名称并提交时创建自定义运营商', (tester) async {
    CarrierChoice? picked;
    await tester.pumpWidget(
      _app(
        const Locale('ja'),
        Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              picked = await CarrierPickerSheet.show(
                context,
                countryCode: 'JP',
              );
            },
            child: const Text('Open'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'IIJmio');
    await tester.pumpAndSettle();
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    expect(picked, isA<CustomCarrierChoice>());
    expect((picked! as CustomCarrierChoice).name, 'IIJmio');
  });
}
