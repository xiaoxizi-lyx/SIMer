import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  Rect? lastScanWindow;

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
  Future<void> updateScanWindow(Rect? window) async {
    lastScanWindow = window;
  }
}

class _DeniedScanner extends _FakeScanner {
  _DeniedScanner() : super(null);

  final captures = StreamController<BarcodeCapture?>.broadcast();

  void closeCaptures() => unawaited(captures.close());

  @override
  Stream<BarcodeCapture?> get barcodesStream => captures.stream;

  bool granted = false;
  int startCount = 0;

  @override
  Future<MobileScannerViewAttributes> start(StartOptions options) async {
    startCount++;
    if (granted) return super.start(options);
    throw const MobileScannerException(
      errorCode: MobileScannerErrorCode.permissionDenied,
    );
  }
}

Future<_FakeScanner> _showScanner(
  WidgetTester tester, {
  required double height,
  double width = 360,
  double topInset = 0,
  double bottomInset = 0,
  double scale = 1,
  Locale locale = const Locale('ja'),
  String? code,
  bool denied = false,
}) async {
  final original = MobileScannerPlatform.instance;
  final scanner = denied ? _DeniedScanner() : _FakeScanner(code);
  if (scanner is _DeniedScanner) addTearDown(scanner.closeCaptures);
  MobileScannerPlatform.instance = scanner;
  addTearDown(() => MobileScannerPlatform.instance = original);
  tester.view.devicePixelRatio = 3;
  tester.view.physicalSize = Size(width * 3, height * 3);
  tester.view.padding = FakeViewPadding(
    top: topInset * 3,
    bottom: bottomInset * 3,
  );
  tester.view.viewPadding = FakeViewPadding(
    top: topInset * 3,
    bottom: bottomInset * 3,
  );
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      locale: locale,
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
  return scanner;
}

void main() {
  for (final attempts in [1, 2]) {
    testWidgets('拒绝后从设置返回 $attempts 次，单次扫码只转发一次且退出后解除订阅', (tester) async {
      const channel = MethodChannel('io.github.xiaoxizi_lyx.simer/platform');
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (call) async => null);
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

      final scanner = await _showScanner(
        tester,
        height: 800,
        denied: true,
      ) as _DeniedScanner;
      final l = lookupAppLocalizations(const Locale('ja'));
      for (var n = 1; n <= attempts; n++) {
        await tester.tap(find.text(l.scanOpenSettings));
        await tester.pump();
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
        scanner.granted = n == attempts;
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );
        await tester.pumpAndSettle();
      }
      final controller = tester
          .widget<MobileScanner>(find.byType(MobileScanner))
          .controller!;
      expect(controller.value.isRunning, isTrue);
      final received = <BarcodeCapture>[];
      final subscription = controller.barcodes.listen(received.add);
      scanner.captures.add(
        const BarcodeCapture(
          barcodes: [
            Barcode(
              format: BarcodeFormat.qrCode,
              rawValue: r'LPA:1$rsp.example.com$TEST',
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(l.scanResultTitle), findsOneWidget);
      unawaited(subscription.cancel());
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
      final stillSubscribed = scanner.captures.hasListener;
      expect(
        (received.length, stillSubscribed),
        (1, false),
        reason: '一次平台事件应仅转发一次，退出扫码页后不应残留监听',
      );
    });
  }

  testWidgets('拒绝相机权限后粘贴不完整的激活码，错误提示不应挤出粘贴按钮', (tester) async {
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.getData') return {'text': r'LPA:1$'};
      return null;
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    await _showScanner(
      tester,
      width: 360,
      height: 400,
      scale: 2,
      topInset: 24,
      bottomInset: 24,
      denied: true,
    );
    final paste = find.byIcon(Icons.content_paste_rounded);
    expect(paste.hitTestable(), findsOneWidget);
    await tester.tap(paste);
    await tester.pumpAndSettle();
    final error = tester.takeException();
    final visible = paste.hitTestable().evaluate().isNotEmpty;
    final l = lookupAppLocalizations(const Locale('ja'));
    expect(find.text(l.qrErrorIncomplete), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(paste.hitTestable(), findsOneWidget);
    expect(error, isNull);
    expect(visible, isTrue);
  });

  testWidgets('在设置中授予相机权限后返回原页面可继续扫码', (tester) async {
    const channel = MethodChannel('io.github.xiaoxizi_lyx.simer/platform');
    final messenger = tester.binding.defaultBinaryMessenger;
    var openedSettings = false;
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'openAppSettings') openedSettings = true;
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final scanner = await _showScanner(tester, height: 800, denied: true);
    final l = lookupAppLocalizations(const Locale('ja'));
    expect(find.text(l.scanPermissionDenied), findsOneWidget);
    await tester.tap(find.text(l.scanOpenSettings));
    await tester.pump();
    expect(openedSettings, isTrue);

    final lifecycle = tester.binding.handleAppLifecycleStateChanged;
    lifecycle(AppLifecycleState.inactive);
    lifecycle(AppLifecycleState.hidden);
    lifecycle(AppLifecycleState.paused);
    (scanner as _DeniedScanner).granted = true;
    lifecycle(AppLifecycleState.hidden);
    lifecycle(AppLifecycleState.inactive);
    lifecycle(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.text(l.scanPermissionDenied), findsNothing);
    expect(
      tester
          .widget<MobileScanner>(find.byType(MobileScanner))
          .controller!
          .value
          .isRunning,
      isTrue,
    );
  });

  testWidgets('未跳转设置或返回后仍无权限时不会重复启动相机', (tester) async {
    const channel = MethodChannel('io.github.xiaoxizi_lyx.simer/platform');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async => null);
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final scanner =
        await _showScanner(tester, height: 800, denied: true) as _DeniedScanner;
    final l = lookupAppLocalizations(const Locale('ja'));
    final lifecycle = tester.binding.handleAppLifecycleStateChanged;
    expect(scanner.startCount, 1);

    // 未点击前往设置直接切后台再返回，不应重试启动
    lifecycle(AppLifecycleState.paused);
    lifecycle(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(scanner.startCount, 1);

    // 点击前往设置但仍未授权，返回后仅重试一次
    await tester.tap(find.text(l.scanOpenSettings));
    await tester.pump();
    lifecycle(AppLifecycleState.paused);
    lifecycle(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(scanner.startCount, 2);
    expect(find.text(l.scanPermissionDenied), findsOneWidget);

    // 再次切后台返回，不应再次重试
    lifecycle(AppLifecycleState.paused);
    lifecycle(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(scanner.startCount, 2);

    // 扫码页被其他页面遮挡时返回前台，不应启动相机
    await tester.tap(find.text(l.scanOpenSettings));
    await tester.pump();
    final nav = tester.state<NavigatorState>(find.byType(Navigator));
    unawaited(
      nav.push(
        MaterialPageRoute<void>(builder: (_) => const SizedBox.shrink()),
      ),
    );
    await tester.pumpAndSettle();
    scanner.granted = true;
    lifecycle(AppLifecycleState.paused);
    lifecycle(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(scanner.startCount, 2);
  });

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

  for (final locale in const [Locale('ja'), Locale('en')]) {
    testWidgets(
      '相机权限被拒后隐藏常规提示且可点击设置按钮 (${locale.languageCode}, 412 × 892dp, 1.3x)',
      (tester) async {
        const channel = MethodChannel('io.github.xiaoxizi_lyx.simer/platform');
        var openedSettings = 0;
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          channel,
          (call) async {
            if (call.method == 'openAppSettings') openedSettings++;
            return null;
          },
        );
        addTearDown(
          () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
            channel,
            null,
          ),
        );

        await _showScanner(
          tester,
          width: 412,
          height: 892,
          scale: 1.3,
          topInset: 24,
          bottomInset: 48,
          locale: locale,
          denied: true,
        );
        final l = lookupAppLocalizations(locale);
        expect(find.text(l.scanHint), findsNothing);

        final settings = find.text(l.scanOpenSettings);
        expect(settings, findsOneWidget);
        expect(settings.hitTestable(), findsOneWidget);
        await tester.tap(settings);
        await tester.pump();
        expect(openedSettings, 1);

        // 相册识别与粘贴入口仍可点击
        expect(
          find.byIcon(Icons.photo_library_rounded).hitTestable(),
          findsOneWidget,
        );
        expect(
          find.byIcon(Icons.content_paste_rounded).hitTestable(),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      },
    );
  }

  for (final (width, height, scale, inset) in const [
    (320.0, 568.0, 1.0, 24.0),
    (360.0, 640.0, 1.6, 0.0),
    (320.0, 568.0, 1.6, 24.0),
    (320.0, 568.0, 2.0, 24.0),
    (360.0, 400.0, 1.6, 24.0),
  ]) {
    testWidgets('日语扫码提示、取景框与工具栏不重叠且识别区有效 ($width × ${height}dp, ${scale}x)', (
      tester,
    ) async {
      final scanner = await _showScanner(
        tester,
        width: width,
        height: height,
        scale: scale,
        bottomInset: inset,
      );
      final l = lookupAppLocalizations(const Locale('ja'));
      final title = tester.getRect(find.text(l.scanTitle));
      final hint = tester.getRect(find.text(l.scanHint));
      final scanWindow = tester
          .widget<MobileScanner>(find.byType(MobileScanner))
          .scanWindow;

      expect(scanWindow, isNotNull);
      expect(scanWindow!.width, greaterThanOrEqualTo(120));
      expect(scanWindow.height, greaterThanOrEqualTo(120));
      expect(scanner.lastScanWindow, isNotNull);
      expect(scanner.lastScanWindow!.width, greaterThan(0));
      expect(scanner.lastScanWindow!.height, greaterThan(0));
      expect(title.bottom, lessThanOrEqualTo(scanWindow.top));
      expect(scanWindow.bottom, lessThanOrEqualTo(hint.top));

      for (final icon in [
        Icons.flash_off_rounded,
        Icons.photo_library_rounded,
        Icons.content_paste_rounded,
        Icons.cameraswitch_rounded,
      ]) {
        final finder = find.byIcon(icon);
        final button = tester.getRect(finder);
        expect(
          hint.overlaps(button),
          isFalse,
          reason: '提示区域 $hint 与按钮 $button 相交',
        );
        expect(
          hint.bottom,
          lessThanOrEqualTo(button.top),
          reason: '提示底部 ${hint.bottom} 应在按钮顶部 ${button.top} 之上',
        );
        expect(finder.hitTestable(), findsOneWidget);
      }
      expect(tester.takeException(), isNull);
    });
  }
}
