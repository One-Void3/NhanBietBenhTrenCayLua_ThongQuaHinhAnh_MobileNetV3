import 'package:flutter/material.dart';
import '../constants.dart';
import '../data/mock_data.dart';
import 'status_pill.dart';

/// A card for the diagnosis history list.
/// Displays thumbnail, disease name, date/time, weather, confidence badge, and chevron.
class DiagnosisCard extends StatelessWidget {
  final DiagnosisRecord record;
  final VoidCallback? onTap;

  const DiagnosisCard({
    super.key,
    required this.record,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap ?? () {},
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Thumbnail placeholder
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.greenLight,
                  borderRadius: BorderRadius.circular(AppRadius.avatar),
                ),
                child: const Icon(
                  Icons.eco,
                  color: AppColors.primary,
                  size: AppIconSize.lg,
                ),
              ),
              const SizedBox(width: AppSpacing.md),

              // Details column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Disease name + confidence badge
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            record.diseaseName,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        StatusPill(
                          label: '${record.confidencePercent}%',
                          status: record.status,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),

                    // Date and time
                    Text(
                      '${record.date}, ${record.time}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 2),

                    // Weather snippet
                    Row(
                      children: [
                        const Icon(
                          Icons.cloud_outlined,
                          size: 14,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          record.weather,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Chevron
              const Padding(
                padding: EdgeInsets.only(top: AppSpacing.lg),
                child: Icon(
                  Icons.chevron_right,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
