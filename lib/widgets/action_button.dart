import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../constants/app_constants.dart';

class ActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color? textColor;
  final IconData? icon;
  final bool isLarge;
  final bool isEnabled;

  const ActionButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.backgroundColor,
    this.textColor,
    this.icon,
    this.isLarge = false,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isEnabled ? onPressed : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: textColor ?? AppColors.textPrimary,
        padding: EdgeInsets.symmetric(
          horizontal: isLarge ? 32 : 20,
          vertical: isLarge ? 18 : 14,
        ),
        elevation: isEnabled ? 4 : 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        disabledBackgroundColor: backgroundColor.withOpacity(0.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: isLarge ? 24 : 20),
            SizedBox(width: isLarge ? 12 : 8),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: isLarge ? 18 : 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    ).animate().scale(
          duration: AppConstants.shortAnimation,
          curve: Curves.easeOut,
        );
  }
}

class RunButton extends StatelessWidget {
  final int runs;
  final VoidCallback onPressed;
  final bool isEnabled;

  const RunButton({
    super.key,
    required this.runs,
    required this.onPressed,
    this.isEnabled = true,
  });

  Color get _backgroundColor {
    switch (runs) {
      case 4:
        return AppColors.accentBlue;
      case 6:
        return AppColors.accentOrange;
      default:
        return AppColors.primaryGreen;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isEnabled ? onPressed : null,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isEnabled
                  ? [_backgroundColor, _backgroundColor.withOpacity(0.7)]
                  : [Colors.grey, Colors.grey.withOpacity(0.5)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: isEnabled
                ? [
                    BoxShadow(
                      color: _backgroundColor.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: Text(
              runs.toString(),
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ),
      ),
    ).animate().scale(
          duration: AppConstants.shortAnimation,
          curve: Curves.easeOut,
        );
  }
}
