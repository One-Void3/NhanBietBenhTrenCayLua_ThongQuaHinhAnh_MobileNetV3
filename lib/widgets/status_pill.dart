import 'package:flutter/material.dart';
import '../constants.dart';
import '../data/mock_data.dart';

/// A small color-coded pill label used to indicate scan status.
class StatusPill extends StatelessWidget {
  final String label;
  final ScanStatus status;

  const StatusPill({
    super.key,
    required this.label,
    required this.status,
  });

  Color get _backgroundColor {
    switch (status) {
      case ScanStatus.danger:
        return AppColors.redLight;
      case ScanStatus.healthy:
        return AppColors.greenLight;
      case ScanStatus.warning:
        return AppColors.orangeLight;
      case ScanStatus.neutral:
        return AppColors.divider;
    }
  }

  Color get _textColor {
    switch (status) {
      case ScanStatus.danger:
        return AppColors.red;
      case ScanStatus.healthy:
        return AppColors.primaryDark;
      case ScanStatus.warning:
        return AppColors.orange;
      case ScanStatus.neutral:
        return AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.chip),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: _textColor,
        ),
      ),
    );
  }
}
