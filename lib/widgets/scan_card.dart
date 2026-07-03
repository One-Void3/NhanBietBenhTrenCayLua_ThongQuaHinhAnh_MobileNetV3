import 'package:flutter/material.dart';
import '../constants.dart';
import '../data/mock_data.dart';
import 'status_pill.dart';

/// A card representing a single recent scan entry.
/// Shows thumbnail placeholder, field name, date, status pill, and chevron.
class ScanCard extends StatelessWidget {
  final RecentScan scan;
  final VoidCallback? onTap;

  const ScanCard({
    super.key,
    required this.scan,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap ?? () {},
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              // Thumbnail placeholder
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.greenLight,
                  borderRadius: BorderRadius.circular(AppRadius.avatar),
                ),
                child: const Icon(
                  Icons.eco,
                  color: AppColors.primary,
                  size: AppIconSize.md,
                ),
              ),
              const SizedBox(width: AppSpacing.md),

              // Field name + date
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      scan.fieldName,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      scan.date,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),

              // Status pill
              StatusPill(label: scan.result, status: scan.status),
              const SizedBox(width: AppSpacing.sm),

              // Chevron
              const Icon(
                Icons.chevron_right,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
