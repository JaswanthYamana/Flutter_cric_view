import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class BallTrackerWidget extends StatelessWidget {
  final List<String> balls;
  final int currentOver;

  const BallTrackerWidget({
    super.key,
    required this.balls,
    required this.currentOver,
  });

  @override
  Widget build(BuildContext context) {
    // Get last 6 balls for current over
    final overBalls = balls.length > 6 
        ? balls.sublist(balls.length - 6) 
        : balls;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        border: Border.all(
          color: AppColors.primaryGreen.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.sports_cricket,
                color: AppColors.accentGold,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'This Over',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          // Ball tracker
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(6, (index) {
              if (index < overBalls.length) {
                return _BallIndicator(ballValue: overBalls[index]);
              }
              return const _BallIndicator(ballValue: null);
            }),
          ),
        ],
      ),
    );
  }
}

class _BallIndicator extends StatelessWidget {
  final String? ballValue;

  const _BallIndicator({this.ballValue});

  Color get _backgroundColor {
    if (ballValue == null) return AppColors.backgroundLight;
    if (ballValue == 'W') return AppColors.error;
    if (ballValue == '4') return AppColors.accentBlue;
    if (ballValue == '6') return AppColors.accentOrange;
    if (ballValue!.contains('WD') || ballValue!.contains('NB')) {
      return AppColors.warning;
    }
    if (ballValue == '0') return AppColors.textTertiary;
    return AppColors.primaryGreen;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: _backgroundColor,
        shape: BoxShape.circle,
        border: Border.all(
          color: ballValue != null
              ? AppColors.textPrimary.withOpacity(0.2)
              : AppColors.textTertiary.withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: ballValue != null
            ? [
                BoxShadow(
                  color: _backgroundColor.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Center(
        child: Text(
          ballValue ?? '·',
          style: TextStyle(
            fontSize: ballValue != null ? 16 : 24,
            fontWeight: FontWeight.bold,
            color: ballValue != null
                ? AppColors.textPrimary
                : AppColors.textTertiary.withOpacity(0.5),
          ),
        ),
      ),
    );
  }
}
