import 'package:flutter/material.dart';
import '../constants.dart';
import '../data/mock_data.dart';
import '../localization/app_localizations.dart';
import '../widgets/prediction_bar.dart';
import '../utils/camera_permission_helper.dart';

class ScanResultScreen extends StatelessWidget {
  /// When true, the screen was pushed via Navigator (from CameraScanScreen)
  /// and should show a back button instead of being a tab child.
  final bool isPushed;

  const ScanResultScreen({super.key, this.isPushed = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: isPushed,
        title: Text(context.tr('appTitle')),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.share_outlined),
            tooltip: context.tr('shareResult'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Image with overlay ──
            _buildImageSection(context),
            const SizedBox(height: AppSpacing.lg),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Disease Name + Badge ──
                  _buildResultHeader(context),
                  const SizedBox(height: AppSpacing.xxl),

                  // ── Top 3 Predictions ──
                  Text(
                    context.tr('topPredictions'),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ...mockPredictions.asMap().entries.map(
                        (entry) => PredictionBar(
                          label: entry.value.label,
                          percentage: entry.value.percentage,
                          isTop: entry.key == 0,
                        ),
                      ),
                  const SizedBox(height: AppSpacing.xxl),

                  // ── Recommended Actions ──
                  _buildRecommendedActions(context),
                  const SizedBox(height: AppSpacing.xxl),

                  // ── Action Buttons ──
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.save_alt),
                    label: Text(context.tr('saveToHistory')),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  OutlinedButton.icon(
                    onPressed: () =>
                        CameraPermissionHelper.openCameraScan(context),
                    icon: const Icon(Icons.camera_alt_outlined),
                    label: Text(context.tr('scanAnother')),
                  ),
                  const SizedBox(height: AppSpacing.xxl),

                  // ── Disclaimer ──
                  _buildDisclaimer(context),
                  const SizedBox(height: AppSpacing.xxxl),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ────────────────────────────────────────────
  // Sub-builders
  // ────────────────────────────────────────────

  Widget _buildImageSection(BuildContext context) {
    return Stack(
      children: [
        // Placeholder image
        Container(
          width: double.infinity,
          height: 220,
          color: AppColors.greenLight,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.eco, size: 64, color: AppColors.primary),
              SizedBox(height: AppSpacing.sm),
              Text(
                context.tr('riceLeafImage'),
                style: const TextStyle(color: AppColors.primary, fontSize: 14),
              ),
            ],
          ),
        ),

        // "Analysis Complete" overlay
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.symmetric(
              vertical: AppSpacing.md,
              horizontal: AppSpacing.lg,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.6),
                  Colors.transparent,
                ],
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white, size: 20),
                SizedBox(width: AppSpacing.sm),
                Text(
                  context.tr('analysisComplete'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Disease name
        Text(
          context.tr('riceBlast'),
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: AppSpacing.sm),

        // Badge
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: AppColors.redLight,
            borderRadius: BorderRadius.circular(AppRadius.chip),
          ),
          child: Text(
            context.tr('highConfidence'),
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
              color: AppColors.red,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),

        // Match text
        Text(
          context.tr('matchPatterns'),
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildRecommendedActions(BuildContext context) {
    return Card(
      child: ExpansionTile(
        initiallyExpanded: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        leading: const Icon(Icons.checklist, color: AppColors.primary),
        title: Text(
          context.tr('recommendedActions'),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              0,
              AppSpacing.lg,
              AppSpacing.lg,
            ),
            child: Column(
              children: mockRecommendedActions.asMap().entries.map((entry) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${entry.key + 1}. ',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          entry.value,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDisclaimer(BuildContext context) {
    return Card(
      color: AppColors.orangeLight,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.info_outline,
              color: AppColors.orange,
              size: 20,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                context.tr('aiDisclaimer'),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.orange,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
