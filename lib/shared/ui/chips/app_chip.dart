import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class AppChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback? onTap;
  final IconData? icon;

  const AppChip({
    super.key,
    required this.label,
    this.isSelected = false,
    this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final activeBorderColor = isDark ? AppColors.darkPrimary : AppColors.primaryBlue;
    final inactiveBorderColor = isDark ? AppColors.darkBorder : AppColors.border;
    final backgroundColor = isDark ? AppColors.darkSurface : AppColors.surface;
    
    final activeTextColor = isDark ? AppColors.darkPrimary : AppColors.primaryBlue;
    final inactiveTextColor = isDark ? AppColors.darkTextSecondary : AppColors.greyText;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.0),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
          decoration: BoxDecoration(
            color: isSelected ? activeBorderColor.withOpacity(0.08) : backgroundColor,
            borderRadius: BorderRadius.circular(20.0),
            border: Border.all(
              color: isSelected ? activeBorderColor : inactiveBorderColor,
              width: 1.0,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 16.0,
                  color: isSelected ? activeTextColor : inactiveTextColor,
                ),
                const SizedBox(width: 6.0),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 13.0,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: isSelected ? activeTextColor : inactiveTextColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
