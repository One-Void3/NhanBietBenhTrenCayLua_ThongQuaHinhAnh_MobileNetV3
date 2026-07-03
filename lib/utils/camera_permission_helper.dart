import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../screens/camera_scan_screen.dart';

/// Shared helper that checks camera permission and navigates to CameraScanScreen.
/// Used by HomeScreen ("Scan Crop") and ScanResultScreen ("Scan Another").
class CameraPermissionHelper {
  CameraPermissionHelper._();

  /// Requests camera permission and, if granted, pushes [CameraScanScreen].
  /// Shows appropriate feedback when permission is denied or permanently denied.
  static Future<void> openCameraScan(BuildContext context) async {
    final status = await Permission.camera.status;

    if (!context.mounted) return;

    if (status.isGranted) {
      _navigateToCamera(context);
      return;
    }

    if (status.isPermanentlyDenied) {
      _showPermanentlyDeniedDialog(context);
      return;
    }

    // Request permission (covers denied, restricted, limited, etc.)
    final result = await Permission.camera.request();

    if (!context.mounted) return;

    if (result.isGranted) {
      _navigateToCamera(context);
    } else if (result.isPermanentlyDenied) {
      _showPermanentlyDeniedDialog(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Camera permission is required to scan rice leaves.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  // ─────────────────────────────────────────────

  static void _navigateToCamera(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const CameraScanScreen(),
        fullscreenDialog: true,
      ),
    );
  }

  static void _showPermanentlyDeniedDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.camera_alt_outlined, size: 24),
            SizedBox(width: 8),
            Text('Camera Access Disabled'),
          ],
        ),
        content: const Text(
          'Camera access is disabled. Please enable it in app settings to scan rice leaves.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              openAppSettings();
            },
            child: const Text('Open Settings'),
          ),
        ],
      ),
    );
  }
}
