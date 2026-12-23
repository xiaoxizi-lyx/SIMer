import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:simer/l10n/app_localizations.dart';
import 'package:simer/providers/locale_provider.dart';
import 'package:simer/screens/qr_scanner_screen.dart';
import 'package:simer/theme/app_theme.dart';

// 模拟扫码平台，避免调用真实摄像头或读取剪贴板。
class _FakeScanner extends MobileScannerPlatform {
  _FakeScanner(this.code);

  final String? code;

  @override
  Stream<BarcodeCapture?> get barcodesStream => code == null
      ? const Stream.empty()
      : Stream.value(
          BarcodeCapture(
            barcodes: [Barcode(format: BarcodeFormat.qrCode, rawValue: code)],
          ),
        );

  @override
  Stream<TorchState> get torchStateStream => const Stream.empty();

  @override
  Stream<double> get zoomScaleStateStream => const Stream.empty();

  @override
  Widget buildCameraView() => const SizedBox.expand();

  @override
  Future<MobileScannerViewAttributes> start(StartOptions options) async =>
      const MobileScannerViewAttributes(
        cameraDirection: CameraFacing.back,
        currentTorchMode: TorchState.off,
        size: Size(720, 1280),
      );

  @override
  Future<void> stop() async {}

  @override
  Future<void> dispose() async {}

  @override
  Future<void> updateScanWindow(Rect? window) async {}
}

Future<void> _showScanner(
  WidgetTester tester, {
  required double height,
  double scale = 1,
  String? code,
}) async {
  final original = MobileScannerPlatform.instance;
  MobileScannerPlatform.instance = _FakeScanner(code);
  addTearDown(() => MobileScannerPlatform.instance = original);
  tester.view.devicePixelRatio = 3;
  tester.view.physicalSize = Size(1080, height * 3);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      locale: const Locale('ja'),
      localeListResolutionCallback: (locales, _) =>
          LocaleProvider.resolve(locales ?? const []),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      home: const QrScannerScreen(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('日语扫码结果含 OID 和确认码提示时可以点到确认按钮 (360×720dp)', (tester) async {
    await _showScanner(
      tester,
      height: 720,
      code: r'LPA:1$rsp.example.com$ABCD-1234-EFGH-5678$1.2.3.4$1',
    );
    final l = lookupAppLocalizations(const Locale('ja'));
    expect(find.text(l.scanNeedsConfirmationCode), findsOneWidget);
    final confirm = find.text(l.scanUseResult);
    await tester.ensureVisible(confirm);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(confirm.hitTestable(), findsOneWidget);
  });

  testWidgets('日语扫码工具栏在大字体下不溢出且可以切换摄像头 (360dp, 1.6x)', (tester) async {
    await _showScanner(tester, height: 800, scale: 1.6);
    expect(tester.takeException(), isNull);
    expect(
      find.byIcon(Icons.cameraswitch_rounded).hitTestable(),
      findsOneWidget,
    );
  });
}
