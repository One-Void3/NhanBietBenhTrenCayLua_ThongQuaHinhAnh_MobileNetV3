import 'package:flutter/material.dart';
import '../constants.dart';
import '../data/mock_data.dart';
import '../localization/app_localizations.dart';
import '../widgets/weather_card.dart';
import '../widgets/section_header.dart';
import '../widgets/scan_card.dart';
import '../utils/camera_permission_helper.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.md),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.brownLight,
              child: Text(
                'T',
                style: TextStyle(
                  color: AppColors.brown,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.lg),

            // ── Greeting ──
            Text(
              context.tr('welcomeBack'),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Text(
              context.trArg('helloUser', 'Tâm'),
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: AppSpacing.lg),

            // ── Weather Card ──
            const WeatherCard(
              temperature: '31°C',
              condition: 'Cloudy · An Giang Field',
            ),
            const SizedBox(height: AppSpacing.lg),

            // ── Scan Crop Card ──
            _buildScanCropCard(context),
            const SizedBox(height: AppSpacing.xxl),

            // ── Recent Scans ──
            SectionHeader(
              title: context.tr('recentScans'),
              actionLabel: context.tr('viewAll'),
              onAction: () {},
            ),
            ...mockRecentScans.map(
              (scan) => ScanCard(scan: scan),
            ),
            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }

  Widget _buildScanCropCard(BuildContext context) {
    return Card(
      color: AppColors.primary,
      child: InkWell(
        onTap: () => CameraPermissionHelper.openCameraScan(context),
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Row(
            children: [
              // Camera icon
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(AppRadius.card),
                ),
                child: const Icon(
                  Icons.camera_alt_rounded,
                  color: Colors.white,
                  size: AppIconSize.xl,
                ),
              ),
              const SizedBox(width: AppSpacing.lg),

              // Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr('scanCrop'),
                      style:
                          Theme.of(context).textTheme.headlineMedium?.copyWith(
                                color: Colors.white,
                              ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      context.tr('identifyPests'),
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white70,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
