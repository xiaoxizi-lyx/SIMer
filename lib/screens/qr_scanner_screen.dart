import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../providers/auth_provider.dart';
import '../services/platform_service.dart';
import '../services/qr_parser_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_fonts.dart';

/// eSIM 二维码扫描页。
///
/// 支持相机扫描、从相册图片识别、粘贴激活码文本三种方式。
/// 用户确认后通过 [Navigator.pop] 返回 [QrParseResult]（一定是解析成功的结果）。
class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen({super.key});

  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen> {
  final MobileScannerController _controller = MobileScannerController(
    formats: const [BarcodeFormat.qrCode],
  );

  /// 结果弹窗打开或正在识别图片时，忽略相机的识别结果。
  bool _busy = false;

  /// 最近一次被拒绝的内容，避免对同一个非激活码二维码反复提示。
  String? _lastRejected;
  String? _hint;
  Timer? _hintTimer;
  final _ScanWindowHolder _scanWindowHolder = _ScanWindowHolder();
  Rect? _scanWindow;
  bool _scanWindowUpdateScheduled = false;

  @override
  void dispose() {
    _hintTimer?.cancel();
    unawaited(_controller.dispose());
    super.dispose();
  }

  void _handleScanWindowLayout(Rect window) {
    _scanWindowHolder.window = window;
    if (_scanWindow == window || _scanWindowUpdateScheduled) return;
    _scanWindowUpdateScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scanWindowUpdateScheduled = false;
      if (!mounted || _scanWindow == _scanWindowHolder.window) return;
      setState(() => _scanWindow = _scanWindowHolder.window);
    });
  }

  @override
  Widget build(BuildContext context) {
    final safePadding = MediaQuery.paddingOf(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Stack(
          children: [
            MobileScanner(
              controller: _controller,
              scanWindow: _scanWindow,
              onDetect: _onDetect,
              errorBuilder: _buildError,
            ),
            CustomMultiChildLayout(
              delegate: _ScannerLayoutDelegate(
                padding: safePadding,
                onScanWindow: _handleScanWindowLayout,
              ),
              children: [
                LayoutId(
                  id: _ScannerSlot.overlay,
                  child: IgnorePointer(
                    child: CustomPaint(
                      painter: _ScanOverlayPainter(
                        _scanWindowHolder,
                        _scanWindow,
                      ),
                    ),
                  ),
                ),
                LayoutId(id: _ScannerSlot.topBar, child: _buildTopBar(context)),
                LayoutId(
                  id: _ScannerSlot.hint,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: _buildHint(),
                  ),
                ),
                LayoutId(
                  id: _ScannerSlot.controls,
                  child: _buildBottomControls(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHint() {
    final hint = _hint;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: Text(
        hint ?? context.l10n.scanHint,
        key: ValueKey(hint),
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: hint == null
              ? Colors.white.withValues(alpha: 0.8)
              : AppColors.countdownWarning,
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.close_rounded, color: Colors.white),
            tooltip: context.l10n.commonClose,
            onPressed: () => Navigator.of(context).pop(),
          ),
          Expanded(
            child: Text(
              context.l10n.scanTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 48), // 与左侧按钮对称
        ],
      ),
    );
  }

  Widget _buildBottomControls() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Wrap(
        alignment: WrapAlignment.spaceEvenly,
        spacing: 4,
        runSpacing: 8,
        children: [
          ValueListenableBuilder<MobileScannerState>(
            valueListenable: _controller,
            builder: (context, state, _) {
              final torch = state.torchState;
              return _ControlButton(
                icon: torch == TorchState.on
                    ? Icons.flash_on_rounded
                    : Icons.flash_off_rounded,
                label: context.l10n.scanTorch,
                onTap: torch == TorchState.unavailable
                    ? null
                    : _controller.toggleTorch,
              );
            },
          ),
          _ControlButton(
            icon: Icons.photo_library_rounded,
            label: context.l10n.scanFromImage,
            onTap: _scanImage,
          ),
          _ControlButton(
            icon: Icons.content_paste_rounded,
            label: context.l10n.scanPaste,
            onTap: _pasteActivationCode,
          ),
          _ControlButton(
            icon: Icons.cameraswitch_rounded,
            label: context.l10n.scanSwitchCamera,
            onTap: _controller.switchCamera,
          ),
        ],
      ),
    );
  }

  Widget _buildError(BuildContext context, MobileScannerException error) {
    final denied = error.errorCode == MobileScannerErrorCode.permissionDenied;
    return ColoredBox(
      color: Colors.black,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                denied
                    ? Icons.no_photography_rounded
                    : Icons.error_outline_rounded,
                size: 56,
                color: Colors.white70,
              ),
              const SizedBox(height: 16),
              Text(
                denied
                    ? context.l10n.scanPermissionDenied
                    : context.l10n.scanCameraUnavailable,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                context.l10n.scanAlternatives,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13, color: Colors.white70),
              ),
              if (denied) ...[
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: PlatformService.openAppSettings,
                  child: Text(context.l10n.scanOpenSettings),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // ── 识别 ──

  void _onDetect(BarcodeCapture capture) {
    if (_busy) return;
    final raw = _firstValue(capture);
    if (raw == null || raw == _lastRejected) return;
    unawaited(_handle(raw));
  }

  Future<void> _scanImage() async {
    if (_busy) return;
    _busy = true;
    File? tempCopy;
    String? raw;
    try {
      final file = await context.read<AuthProvider>().withoutAutoLock(
        () => FilePicker.pickFile(type: FileType.image),
      );
      if (file == null) return;
      var path = file.path;
      if (path == null) {
        // 非文件 URI（如 content://）时先复制到临时文件再识别
        final dir = await getTemporaryDirectory();
        tempCopy = File(p.join(dir.path, 'simer_scan_${file.name}'));
        await tempCopy.writeAsBytes(await file.readAsBytes(), flush: true);
        path = tempCopy.path;
      }
      final capture = await _controller.analyzeImage(
        path,
        formats: const [BarcodeFormat.qrCode],
      );
      raw = capture == null ? null : _firstValue(capture);
      if (raw == null && mounted) _showHint(context.l10n.scanNoQrInImage);
    } on Exception catch (e) {
      debugPrint('识别图片失败: $e');
      if (mounted) _showHint(context.l10n.scanImageFailed);
    } finally {
      if (tempCopy != null && tempCopy.existsSync()) tempCopy.deleteSync();
      await FilePicker.clearTemporaryFiles();
      _busy = false;
    }
    if (raw != null) await _handle(raw, fromCamera: false);
  }

  Future<void> _pasteActivationCode() async {
    if (_busy) return;
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim() ?? '';
    if (text.isEmpty) {
      if (mounted) _showHint(context.l10n.scanClipboardEmpty);
      return;
    }
    await _handle(text, fromCamera: false);
  }

  Future<void> _handle(String raw, {bool fromCamera = true}) async {
    final result = QrParserService.parse(raw);
    final code = result.code;
    if (code == null) {
      if (fromCamera) _lastRejected = raw;
      if (mounted) _showHint(result.errorMessage(context.l10n)!);
      return;
    }

    _busy = true;
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _ResultSheet(code: code),
    );
    if (!mounted) return;
    if (confirmed == true) {
      Navigator.of(context).pop(result);
      return;
    }
    // 弹窗以任何方式关闭（按钮、下滑、返回键）后都恢复扫描
    _busy = false;
    _lastRejected = null;
  }

  static String? _firstValue(BarcodeCapture capture) {
    for (final barcode in capture.barcodes) {
      final value = barcode.rawValue;
      if (value != null && value.trim().isNotEmpty) return value;
    }
    return null;
  }

  void _showHint(String message) {
    if (!mounted) return;
    _hintTimer?.cancel();
    setState(() => _hint = message);
    _hintTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) setState(() => _hint = null);
    });
  }
}

class _ResultSheet extends StatelessWidget {
  const _ResultSheet({required this.code});

  final LpaActivationCode code;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final secondary = Theme.of(context).colorScheme.onSurface
        .withValues(alpha: 0.6);
    Widget field(String label, String value) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 12, color: secondary)),
          const SizedBox(height: 2),
          SelectableText(
            value,
            style: const TextStyle(
              fontFamily: AppFonts.mono,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.statusActive,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l.scanResultTitle,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            field(l.fieldSmdpAddress, code.smdpAddress),
            field(l.scanResultMatchingId, code.matchingId),
            if (code.smdpOid != null) field('SM-DP+ OID', code.smdpOid!),
            if (code.confirmationCodeRequired)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.countdownWarning.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  l.scanNeedsConfirmationCode,
                  style: const TextStyle(fontSize: 13),
                ),
              ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: Text(l.scanAgain),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    child: Text(l.scanUseResult),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  const _ControlButton({required this.icon, required this.label, this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      child: InkResponse(
        onTap: onTap,
        radius: 36,
        child: Opacity(
          opacity: enabled ? 1 : 0.4,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.white, size: 22),
              ),
              const SizedBox(height: 6),
              ExcludeSemantics(
                child: Text(
                  label,
                  style: const TextStyle(fontSize: 11, color: Colors.white70),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _ScannerSlot { overlay, topBar, hint, controls }

class _ScanWindowHolder {
  Rect window = Rect.zero;
}

/// 统一协调顶栏、取景框、提示文字与底部工具栏的纵向位置：
/// 优先为顶栏、提示文字和工具栏留足空间，必要时自动上移或缩小取景框，
/// 保证工具栏换行或字号放大时不会与提示文字重叠。
class _ScannerLayoutDelegate extends MultiChildLayoutDelegate {
  _ScannerLayoutDelegate({required this.padding, required this.onScanWindow});

  final EdgeInsets padding;
  final ValueChanged<Rect> onScanWindow;

  static const double _topGap = 12;
  static const double _hintGap = 20;
  static const double _bottomGap = 16;

  @override
  void performLayout(Size size) {
    final safeLeft = padding.left;
    final safeTop = padding.top;
    final safeWidth = math.max(0.0, size.width - padding.horizontal);
    final safeHeight = math.max(0.0, size.height - padding.vertical);

    final topSize = layoutChild(
      _ScannerSlot.topBar,
      BoxConstraints(
        minWidth: safeWidth,
        maxWidth: safeWidth,
        maxHeight: safeHeight,
      ),
    );
    positionChild(_ScannerSlot.topBar, Offset(safeLeft, safeTop));

    final remainingAfterTop = math.max(0.0, safeHeight - topSize.height);
    final controlsSize = layoutChild(
      _ScannerSlot.controls,
      BoxConstraints(
        minWidth: safeWidth,
        maxWidth: safeWidth,
        maxHeight: remainingAfterTop,
      ),
    );
    final controlsTop = size.height - padding.bottom - controlsSize.height;
    positionChild(_ScannerSlot.controls, Offset(safeLeft, controlsTop));

    final corridorTop = safeTop + topSize.height;
    final corridorHeight = math.max(0.0, controlsTop - corridorTop);

    final hintSize = layoutChild(
      _ScannerSlot.hint,
      BoxConstraints(
        minWidth: safeWidth,
        maxWidth: safeWidth,
        maxHeight: corridorHeight,
      ),
    );

    final maxWindowHeight = math.max(
      0.0,
      corridorHeight - _topGap - _hintGap - hintSize.height - _bottomGap,
    );
    final windowSide = math.min(safeWidth * 0.7, maxWindowHeight);

    final Rect scanWindow;
    final double hintTop;
    if (windowSide > 0) {
      final groupHeight = windowSide + _hintGap + hintSize.height;
      final usableTop = corridorTop + _topGap;
      final usableHeight = math.max(0.0, corridorHeight - _topGap - _bottomGap);
      final slack = math.max(0.0, usableHeight - groupHeight);
      final windowTop = usableTop + slack / 2;
      scanWindow = Rect.fromLTWH(
        safeLeft + (safeWidth - windowSide) / 2,
        windowTop,
        windowSide,
        windowSide,
      );
      hintTop = windowTop + windowSide + _hintGap;
    } else {
      scanWindow = Rect.zero;
      hintTop =
          corridorTop + math.max(0.0, (corridorHeight - hintSize.height) / 2);
    }

    positionChild(_ScannerSlot.hint, Offset(safeLeft, hintTop));
    onScanWindow(scanWindow);

    layoutChild(_ScannerSlot.overlay, BoxConstraints.tight(size));
    positionChild(_ScannerSlot.overlay, Offset.zero);
  }

  @override
  bool shouldRelayout(_ScannerLayoutDelegate oldDelegate) =>
      oldDelegate.padding != padding;
}

/// 扫描框外的半透明遮罩与边框。
class _ScanOverlayPainter extends CustomPainter {
  const _ScanOverlayPainter(this.holder, this.lastKnownWindow);

  final _ScanWindowHolder holder;
  final Rect? lastKnownWindow;

  @override
  void paint(Canvas canvas, Size size) {
    final window = holder.window;
    if (window.isEmpty) {
      canvas.drawRect(Offset.zero & size, Paint()..color = Colors.black54);
      return;
    }
    final hole = RRect.fromRectAndRadius(window, const Radius.circular(24));
    final mask = Path.combine(
      PathOperation.difference,
      Path()..addRect(Offset.zero & size),
      Path()..addRRect(hole),
    );
    canvas
      ..drawPath(mask, Paint()..color = Colors.black54)
      ..drawRRect(
        hole,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = Colors.white.withValues(alpha: 0.6),
      );
  }

  @override
  bool shouldRepaint(_ScanOverlayPainter oldDelegate) =>
      oldDelegate.lastKnownWindow != lastKnownWindow ||
      oldDelegate.holder.window != lastKnownWindow;
}
