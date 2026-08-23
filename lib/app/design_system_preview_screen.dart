import 'package:flutter/material.dart';
import '../shared/theme/app_colors.dart';
import '../shared/ui/buttons/app_back_button.dart';
import '../shared/ui/buttons/app_icon_action_button.dart';
import '../shared/ui/buttons/app_primary_button.dart';
import '../shared/ui/cards/app_card.dart';
import '../shared/ui/cards/app_metric_card.dart';
import '../shared/ui/chips/app_chip.dart';
import '../shared/ui/skeletons/app_skeleton.dart';

class DesignSystemPreviewScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final bool isDarkMode;

  const DesignSystemPreviewScreen({
    super.key,
    required this.onToggleTheme,
    required this.isDarkMode,
  });

  @override
  State<DesignSystemPreviewScreen> createState() => _DesignSystemPreviewScreenState();
}

class _DesignSystemPreviewScreenState extends State<DesignSystemPreviewScreen> {
  bool _btnLoading = false;
  String _selectedChip = 'Neto';

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: AppBackButton(),
        ),
        title: const Text('Design System Preview'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: AppIconButton(
              icon: isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              onPressed: widget.onToggleTheme,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          _buildSectionHeader('1. Buttons'),
          const SizedBox(height: 12),
          AppPrimaryButton(
            text: 'Primary Action',
            isLoading: _btnLoading,
            onPressed: () async {
              setState(() => _btnLoading = true);
              await Future.delayed(const Duration(seconds: 2));
              if (mounted) setState(() => _btnLoading = false);
            },
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const AppBackButton(),
              const SizedBox(width: 12),
              AppIconButton(
                icon: Icons.notifications_none_rounded,
                onPressed: () {},
              ),
              const SizedBox(width: 12),
              AppIconButton(
                icon: Icons.tune_rounded,
                onPressed: () {},
              ),
            ],
          ),

          const SizedBox(height: 28),
          _buildSectionHeader('2. Chips (Concept Tags)'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: ['Neto', 'Oxxo', 'Renta', 'Nómina', 'Servicios'].map((tag) {
              return AppChip(
                label: tag,
                isSelected: _selectedChip == tag,
                onTap: () => setState(() => _selectedChip = tag),
              );
            }).toList(),
          ),

          const SizedBox(height: 28),
          _buildSectionHeader('3. Cards & Metric Displays'),
          const SizedBox(height: 12),
          AppMetricCard(
            title: 'Balance Total',
            value: '\$148,250.00 MXN',
            subtitle: '+12.4% este mes',
            icon: Icons.account_balance_wallet_rounded,
            iconColor: AppColors.primaryBlue,
            onTap: () {},
          ),
          const SizedBox(height: 12),
          AppCard(
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.brandOrange.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.warning_amber_rounded,
                    color: AppColors.brandOrange,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Alerta de Presupuesto',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: isDark ? AppColors.darkTextPrimary : AppColors.darkText,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Has superado el 85% de tu límite en Renta.',
                        style: TextStyle(
                          fontSize: 13,
                          color: isDark ? AppColors.darkTextSecondary : AppColors.greyText,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),
          _buildSectionHeader('4. Skeletons (Continuous Opacity Loop)'),
          const SizedBox(height: 12),
          const AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSkeleton(width: 140, height: 16),
                SizedBox(height: 12),
                AppSkeleton(width: double.infinity, height: 28),
                SizedBox(height: 8),
                AppSkeleton(width: 200, height: 14),
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    final isDark = widget.isDarkMode;
    return Text(
      title.toUpperCase(),
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.1,
        color: isDark ? AppColors.darkMutedIcon : AppColors.mutedIcon,
      ),
    );
  }
}
