import 'package:flutter/material.dart';
import '../constants.dart';
import '../data/mock_data.dart';
import '../localization/app_localizations.dart';
import '../widgets/diagnosis_card.dart';

class DiagnosisHistoryScreen extends StatefulWidget {
  const DiagnosisHistoryScreen({super.key});

  @override
  State<DiagnosisHistoryScreen> createState() => _DiagnosisHistoryScreenState();
}

class _DiagnosisHistoryScreenState extends State<DiagnosisHistoryScreen> {
  int _selectedFilter = 0;

  List<DiagnosisRecord> get _filteredRecords {
    switch (_selectedFilter) {
      case 1: // High Confidence (>= 85%)
        return mockDiagnosisHistory
            .where((r) => r.confidencePercent >= 85)
            .toList();
      case 2: // Medium Confidence (60-84%)
        return mockDiagnosisHistory
            .where(
              (r) => r.confidencePercent >= 60 && r.confidencePercent < 85,
            )
            .toList();
      case 3: // Low Confidence (< 60%)
        return mockDiagnosisHistory
            .where((r) => r.confidencePercent < 60)
            .toList();
      case 4: // Retake Photo
        return mockDiagnosisHistory
            .where((r) => r.status == ScanStatus.neutral)
            .toList();
      default: // All
        return mockDiagnosisHistory;
    }
  }

  @override
  Widget build(BuildContext context) {
    final records = _filteredRecords;
    final filters = [
      context.tr('all'),
      context.tr('highConfidenceFilter'),
      context.tr('mediumConfidence'),
      context.tr('lowConfidence'),
      context.tr('retakePhoto'),
    ];

    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.greenLight,
              borderRadius: BorderRadius.circular(AppRadius.avatar),
            ),
            child: const Icon(Icons.agriculture, color: AppColors.primary),
          ),
        ),
        title: Text(context.tr('appTitle')),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.account_circle_outlined),
            tooltip: context.tr('profileTooltip'),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Title section ──
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr('diagnosisHistory'),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  context.tr('reviewScans'),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),

          // ── Filter chips ──
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding:
                  const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              itemCount: filters.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(width: AppSpacing.sm),
              itemBuilder: (context, index) {
                final selected = index == _selectedFilter;
                return FilterChip(
                  selected: selected,
                  label: Text(filters[index]),
                  onSelected: (val) =>
                      setState(() => _selectedFilter = index),
                  selectedColor:
                      AppColors.primaryLight.withValues(alpha: 0.2),
                  checkmarkColor: AppColors.primary,
                  side: BorderSide(
                    color: selected
                        ? AppColors.primary
                        : AppColors.divider,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.sm),

          // ── List of cards ──
          Expanded(
            child: records.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 48,
                          color: AppColors.textSecondary.withValues(alpha: 0.4),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          context.tr('noRecords'),
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                    ),
                    itemCount: records.length,
                    itemBuilder: (context, index) {
                      return DiagnosisCard(record: records[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
