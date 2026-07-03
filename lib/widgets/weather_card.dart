import 'package:flutter/material.dart';
import '../constants.dart';
import '../localization/app_localizations.dart';

/// Weather information card with temperature, condition, and location.
class WeatherCard extends StatelessWidget {
  final String temperature;
  final String condition;
  final VoidCallback? onRefresh;

  const WeatherCard({
    super.key,
    required this.temperature,
    required this.condition,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            // Weather icon
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primaryLight.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(AppRadius.avatar),
              ),
              child: const Icon(
                Icons.cloud,
                color: AppColors.primary,
                size: AppIconSize.lg,
              ),
            ),
            const SizedBox(width: AppSpacing.lg),

            // Temperature & condition
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    temperature,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    condition,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),

            // Refresh button
            IconButton(
              onPressed: onRefresh ?? () {},
              icon: const Icon(Icons.refresh, color: AppColors.textSecondary),
              tooltip: context.tr('refreshWeather'),
            ),
          ],
        ),
      ),
    );
  }
}
