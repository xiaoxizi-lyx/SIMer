import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:simer/models/enums.dart';
import 'package:simer/screens/sim_form/sections/esim_section.dart';
import 'package:simer/screens/sim_form/sim_form_draft.dart';

import '../support/l10n.dart';

void main() {
  testWidgets('先填地址和匹配 ID，再填确认码后，复制内容带上确认码标志', (tester) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map<Object?, Object?>)['text'] as String?;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );

    final draft = SimFormDraft.create(usedColors: {})..type = SimType.esim;
    addTearDown(draft.dispose);

    await tester.pumpWidget(
      localizedApp(
        home: Scaffold(
          body: EsimSection(draft: draft, onScan: () {}),
        ),
      ),
    );

    await tester.enterText(
      find.widgetWithText(TextFormField, '例如 rsp.example.com'),
      'rsp.example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Matching ID'),
      'ABC-123',
    );
    await tester.pump();

    await tester.tap(find.text('复制完整激活码'));
    await tester.pump();
    expect(copied, r'LPA:1$rsp.example.com$ABC-123');

    await tester.enterText(
      find.widgetWithText(TextFormField, '如运营商提供'),
      '2468',
    );
    await tester.pump();
    await tester.tap(find.text('复制完整激活码'));
    await tester.pump();
    expect(copied, r'LPA:1$rsp.example.com$ABC-123$$1');
  });
}
