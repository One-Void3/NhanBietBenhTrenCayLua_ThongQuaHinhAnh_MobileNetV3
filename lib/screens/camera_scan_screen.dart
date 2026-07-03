import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import '../constants.dart';
import '../localization/app_localizations.dart';
import 'scan_result_screen.dart';

/// Full-screen camera scan UI with real camera preview.
///
/// Falls back to a mock green gradient if camera initialization fails.
/// TFLite inference and backend logic are NOT implemented — UI only.
class CameraScanScreen extends StatefulWidget {
  const CameraScanScreen({super.key});

  @override
  State<CameraScanScreen> createState() => _CameraScanScreenState();
}

class _CameraScanScreenState extends State<CameraScanScreen>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  // Camera
  CameraController? _cameraController;
  bool _isCameraReady = false;
  bool _cameraError = false;
  bool _flashOn = false;

  // Animation
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // Subtle pulse animation for the scan frame
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        setState(() => _cameraError = true);
        return;
      }

      // Prefer back camera
      final camera = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );

      final controller = CameraController(
        camera,
        ResolutionPreset.high,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.jpeg,
      );

      await controller.initialize();

      if (!mounted) {
        controller.dispose();
        return;
      }

      setState(() {
        _cameraController = controller;
        _isCameraReady = true;
      });
    } catch (e) {
      debugPrint('Camera init error: $e');
      if (mounted) {
        setState(() => _cameraError = true);
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final ctrl = _cameraController;
    if (ctrl == null || !ctrl.value.isInitialized) return;

    if (state == AppLifecycleState.inactive) {
      ctrl.dispose();
      setState(() {
        _cameraController = null;
        _isCameraReady = false;
      });
    } else if (state == AppLifecycleState.resumed) {
      _initCamera();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pulseController.dispose();
    _cameraController?.dispose();
    super.dispose();
  }

  // ────────────────────────────────────────────
  // Flash toggle
  // ────────────────────────────────────────────
  Future<void> _toggleFlash() async {
    setState(() => _flashOn = !_flashOn);
    try {
      await _cameraController?.setFlashMode(
        _flashOn ? FlashMode.torch : FlashMode.off,
      );
    } catch (_) {
      // Some devices don't support torch mode
    }
  }

  // ────────────────────────────────────────────
  // Take photo
  // ────────────────────────────────────────────
  Future<void> _takePhoto() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.tr('photoCaptured')),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    try {
      // Capture the image
      final image = await _cameraController!.takePicture();
      debugPrint('Photo saved to: ${image.path}');

      if (!mounted) return;

      // Navigate to ScanResultScreen with the captured image path
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const ScanResultScreen(isPushed: true),
        ),
      );
    } catch (e) {
      debugPrint('Take photo error: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${context.tr('photoError')}: $e'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ── Camera preview or fallback ──
          _isCameraReady ? _buildCameraPreview() : _buildFallbackBackground(),

          // ── Dark translucent overlay ──
          Container(color: Colors.black.withValues(alpha: 0.35)),

          // ── UI layer ──
          SafeArea(
            child: Column(
              children: [
                // Top bar: close button + instruction pill
                _buildTopBar(context),
                const Spacer(),

                // Scan frame
                _buildScanFrame(),
                const SizedBox(height: AppSpacing.xxl),

                // Instruction text
                Text(
                  context.tr('alignLeaf'),
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
                const Spacer(),

                // Bottom controls
                _buildBottomControls(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ────────────────────────────────────────────
  // Sub-builders
  // ────────────────────────────────────────────

  /// Real camera preview, scaled to fill the screen.
  Widget _buildCameraPreview() {
    final controller = _cameraController!;
    final screenSize = MediaQuery.of(context).size;
    final previewSize = controller.value.previewSize!;

    // previewSize is in landscape orientation (width > height),
    // so we swap for portrait.
    final cameraAspect = previewSize.height / previewSize.width;
    final screenAspect = screenSize.width / screenSize.height;

    // Scale the preview to fill the entire screen (cover mode).
    double scale;
    if (cameraAspect > screenAspect) {
      scale = screenSize.height /
          (screenSize.width / cameraAspect);
    } else {
      scale = screenSize.width /
          (screenSize.height * cameraAspect);
    }
    // Ensure at least 1.0 scale
    if (scale < 1.0) scale = 1.0;

    return Center(
      child: Transform.scale(
        scale: scale,
        child: CameraPreview(controller),
      ),
    );
  }

  /// Fallback when camera is not available — simulated rice-leaf gradient.
  Widget _buildFallbackBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1A3C1A),
            Color(0xFF2E5E2E),
            Color(0xFF3D7A3D),
            Color(0xFF2E5E2E),
            Color(0xFF1A3C1A),
          ],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: 80,
            left: -30,
            child: Transform.rotate(
              angle: -0.3,
              child: Icon(
                Icons.eco,
                size: 180,
                color: Colors.green.withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            bottom: 120,
            right: -20,
            child: Transform.rotate(
              angle: 0.5,
              child: Icon(
                Icons.eco,
                size: 160,
                color: Colors.green.withValues(alpha: 0.06),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _cameraError ? Icons.camera_alt_outlined : Icons.hourglass_top,
                  size: 64,
                  color: Colors.white.withValues(alpha: 0.3),
                ),
                const SizedBox(height: 12),
                Text(
                  _cameraError
                      ? context.tr('cameraNotAvailable')
                      : context.tr('startingCamera'),
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.5),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          // Close button
          _buildCircleButton(
            icon: Icons.close,
            onTap: () => Navigator.of(context).pop(),
          ),
          const Spacer(),

          // Instruction pill
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(AppRadius.chip),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.lightbulb_outline, color: Colors.amber, size: 16),
                SizedBox(width: 6),
                Text(
                  context.tr('tipText'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),

          // Invisible spacer to balance the close button
          const SizedBox(width: 44),
        ],
      ),
    );
  }

  /// Scan frame with animated corner brackets.
  Widget _buildScanFrame() {
    const double frameSize = 260;
    const double cornerLen = 36;
    const double cornerThick = 4;
    const cornerColor = AppColors.primaryLight;

    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _pulseAnimation.value,
          child: child,
        );
      },
      child: SizedBox(
        width: frameSize,
        height: frameSize,
        child: CustomPaint(
          painter: _CornerBracketPainter(
            color: cornerColor,
            cornerLength: cornerLen,
            strokeWidth: cornerThick,
            radius: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomControls(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xxl,
        AppSpacing.xxl,
        AppSpacing.xxl,
        AppSpacing.xxxl,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.65),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Gallery button
          _buildControlButton(
            icon: Icons.photo_library_outlined,
            label: context.tr('gallery'),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(context.tr('galleryLater')),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),

          // Shutter button
          _buildShutterButton(context),

          // Flash button
          _buildControlButton(
            icon: _flashOn ? Icons.flash_on : Icons.flash_off,
            label: context.tr('flash'),
            isActive: _flashOn,
            onTap: _toggleFlash,
          ),
        ],
      ),
    );
  }

  Widget _buildShutterButton(BuildContext context) {
    return GestureDetector(
      onTap: _takePhoto,
      child: Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 4),
        ),
        child: Container(
          margin: const EdgeInsets.all(4),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
          child: const Icon(
            Icons.camera_alt,
            color: AppColors.primaryDark,
            size: 30,
          ),
        ),
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isActive = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: isActive
                  ? AppColors.primaryLight.withValues(alpha: 0.3)
                  : Colors.white.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: isActive ? AppColors.primaryLight : Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              color: isActive ? AppColors.primaryLight : Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircleButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.45),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// Custom painter for corner bracket scan frame
// ──────────────────────────────────────────────
class _CornerBracketPainter extends CustomPainter {
  final Color color;
  final double cornerLength;
  final double strokeWidth;
  final double radius;

  _CornerBracketPainter({
    required this.color,
    required this.cornerLength,
    required this.strokeWidth,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final w = size.width;
    final h = size.height;
    final cl = cornerLength;
    final r = radius;

    // Top-left corner
    canvas.drawPath(
      Path()
        ..moveTo(0, cl)
        ..lineTo(0, r)
        ..quadraticBezierTo(0, 0, r, 0)
        ..lineTo(cl, 0),
      paint,
    );

    // Top-right corner
    canvas.drawPath(
      Path()
        ..moveTo(w - cl, 0)
        ..lineTo(w - r, 0)
        ..quadraticBezierTo(w, 0, w, r)
        ..lineTo(w, cl),
      paint,
    );

    // Bottom-left corner
    canvas.drawPath(
      Path()
        ..moveTo(0, h - cl)
        ..lineTo(0, h - r)
        ..quadraticBezierTo(0, h, r, h)
        ..lineTo(cl, h),
      paint,
    );

    // Bottom-right corner
    canvas.drawPath(
      Path()
        ..moveTo(w - cl, h)
        ..lineTo(w - r, h)
        ..quadraticBezierTo(w, h, w, h - r)
        ..lineTo(w, h - cl),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _CornerBracketPainter oldDelegate) =>
      color != oldDelegate.color ||
      cornerLength != oldDelegate.cornerLength ||
      strokeWidth != oldDelegate.strokeWidth;
}
