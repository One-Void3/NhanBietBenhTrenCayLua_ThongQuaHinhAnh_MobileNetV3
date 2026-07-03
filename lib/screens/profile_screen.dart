import 'package:flutter/material.dart';
import '../constants.dart';
import '../data/mock_data.dart';
import '../localization/app_localizations.dart';
import '../main.dart' show localeProvider;
import '../widgets/profile_menu_tile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _offlineMode = false;

  void _showLanguageDialog() {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Handle bar
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.divider,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                // Title
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: Text(
                    context.tr('selectLanguage'),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                // Vietnamese option
                _buildLanguageOption(
                  label: 'Tiếng Việt',
                  locale: const Locale('vi'),
                  sheetContext: sheetContext,
                ),
                // English option
                _buildLanguageOption(
                  label: 'English',
                  locale: const Locale('en'),
                  sheetContext: sheetContext,
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLanguageOption({
    required String label,
    required Locale locale,
    required BuildContext sheetContext,
  }) {
    final isSelected = localeProvider.locale == locale;
    return ListTile(
      contentPadding:
          const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
      leading: Icon(
        isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
        color: isSelected ? AppColors.primary : AppColors.textSecondary,
      ),
      title: Text(
        label,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          color: isSelected ? AppColors.primary : null,
        ),
      ),
      onTap: () {
        localeProvider.setLocale(locale);
        Navigator.of(sheetContext).pop();
      },
    );
  }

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
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined),
            tooltip: context.tr('settingsTooltip'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.xxl),

            // ── Avatar & User Info ──
            _buildUserHeader(context),
            const SizedBox(height: AppSpacing.xxl),

            // ── Farm Details ──
            _buildSectionTitle(context, context.tr('farmDetails')),
            Card(
              margin: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.sm,
              ),
              child: Column(
                children: [
                  ProfileMenuTile(
                    icon: Icons.landscape_outlined,
                    title: context.tr('totalArea'),
                    subtitle: mockUser.totalArea,
                  ),
                  const Divider(indent: 68),
                  ProfileMenuTile(
                    icon: Icons.grid_view_outlined,
                    title: context.tr('fields'),
                    subtitle: mockUser.fields,
                  ),
                  const Divider(indent: 68),
                  ProfileMenuTile(
                    icon: Icons.calendar_today_outlined,
                    title: context.tr('defaultSeason'),
                    subtitle: mockUser.defaultSeason,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // ── App Settings ──
            _buildSectionTitle(context, context.tr('appSettings')),
            Card(
              margin: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.sm,
              ),
              child: Column(
                children: [
                  ProfileMenuTile(
                    icon: Icons.wifi_off_outlined,
                    title: context.tr('offlineMode'),
                    subtitle: context.tr('analyzeOffline'),
                    trailing: Switch(
                      value: _offlineMode,
                      onChanged: (v) => setState(() => _offlineMode = v),
                      activeTrackColor: AppColors.primaryLight.withValues(alpha: 0.4),
                      activeThumbColor: AppColors.primary,
                    ),
                  ),
                  const Divider(indent: 68),
                  ProfileMenuTile(
                    icon: Icons.language_outlined,
                    title: context.tr('languageSelection'),
                    trailing: Text(
                      localeProvider.displayName,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    onTap: _showLanguageDialog,
                  ),
                  const Divider(indent: 68),
                  ProfileMenuTile(
                    icon: Icons.system_update_outlined,
                    title: context.tr('modelVersion'),
                    subtitle: 'v2.4.1 - Oct 2023',
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.greenLight,
                        borderRadius: BorderRadius.circular(AppRadius.chip),
                      ),
                      child: Text(
                        context.tr('latest'),
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryDark,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // ── Log Out Button ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.logout, color: AppColors.red),
                  label: Text(
                    context.tr('logOut'),
                    style: const TextStyle(
                      color: AppColors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.red),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.button),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),

            // ── Footer ──
            Text(
              context.tr('poweredBy'),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 11,
                    color: AppColors.textSecondary.withValues(alpha: 0.6),
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }

  // ────────────────────────────────────────────
  // Sub-builders
  // ────────────────────────────────────────────

  Widget _buildUserHeader(BuildContext context) {
    return Column(
      children: [
        // Avatar with edit button
        Stack(
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: AppColors.brownLight,
                borderRadius: BorderRadius.circular(AppRadius.card),
              ),
              child: const Icon(
                Icons.person,
                size: 48,
                color: AppColors.brown,
              ),
            ),
            Positioned(
              bottom: -2,
              right: -2,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const Icon(
                  Icons.camera_alt,
                  size: 16,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),

        // Name
        Text(
          mockUser.name,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: AppSpacing.xs),

        // Location
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.location_on_outlined,
              size: 16,
              color: AppColors.textSecondary,
            ),
            const SizedBox(width: 4),
            Text(
              mockUser.location,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
      ),
    );
  }
}
