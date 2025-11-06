import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/match_provider.dart';
import '../constants/app_constants.dart';
import '../widgets/score_card.dart';
import '../widgets/action_button.dart';
import '../widgets/ball_tracker.dart';
import '../utils/format_helper.dart';
import 'match_setup_screen.dart';
import 'match_summary_screen.dart';
import 'extras_dialog.dart';

class ScoringScreen extends ConsumerWidget {
  const ScoringScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final match = ref.watch(matchProvider);

    if (match == null || match.currentInnings == null) {
      return Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: AppColors.darkGradient,
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.sports_cricket,
                  size: 120,
                  color: AppColors.primaryGreen,
                ).animate().scale(
                      duration: AppConstants.longAnimation,
                      curve: Curves.elasticOut,
                    ),
                const SizedBox(height: 24),
                Text(
                  'CrickView Pro',
                  style: Theme.of(context).textTheme.displayMedium,
                ).animate().fadeIn(
                      duration: AppConstants.mediumAnimation,
                    ),
                const SizedBox(height: 12),
                Text(
                  'Professional Cricket Scoring',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ).animate().fadeIn(
                      delay: 200.ms,
                      duration: AppConstants.mediumAnimation,
                    ),
                const SizedBox(height: 48),
                ActionButton(
                  label: 'Start New Match',
                  icon: Icons.add_circle_outline,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const MatchSetupScreen(),
                      ),
                    );
                  },
                  backgroundColor: AppColors.primaryGreen,
                  isLarge: true,
                ).animate().slideY(
                      begin: 0.3,
                      duration: AppConstants.mediumAnimation,
                      curve: Curves.easeOut,
                    ),
              ],
            ),
          ),
        ),
      );
    }

    final innings = match.currentInnings!;
    final ballDescriptions = innings.balls.map((ball) {
      return FormatHelper.getBallDescription(
        ball.runs,
        isWicket: ball.isWicket,
        isWide: ball.isWide,
        isNoBall: ball.isNoBall,
        isBye: ball.isBye,
        isLegBye: ball.isLegBye,
      );
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(innings.teamName),
        actions: [
          IconButton(
            icon: const Icon(Icons.undo),
            onPressed: innings.balls.isEmpty
                ? null
                : () {
                    ref.read(matchProvider.notifier).undoLastBall();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Last ball removed'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
          ),
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => _showMenu(context, ref),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.darkGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.padding),
            child: Column(
              children: [
                // Score Card
                ScoreCard(
                  runs: innings.totalRuns,
                  wickets: innings.wickets,
                  overs: FormatHelper.formatOvers(
                    innings.currentOvers,
                    innings.currentBalls,
                  ),
                  runRate: innings.runRate,
                ).animate().fadeIn().slideY(begin: -0.2),
                
                const SizedBox(height: 24),
                
                // Ball Tracker
                if (innings.balls.isNotEmpty)
                  BallTrackerWidget(
                    balls: ballDescriptions,
                    currentOver: innings.currentOvers,
                  ).animate().fadeIn(delay: 100.ms),
                
                const SizedBox(height: 24),
                
                // Statistics Row
                _buildStatsRow(context, innings).animate().fadeIn(delay: 150.ms),
                
                const SizedBox(height: 32),
                
                // Run Buttons
                Text(
                  'Add Runs',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
                const SizedBox(height: 16),
                
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  alignment: WrapAlignment.center,
                  children: [
                    for (int run in [0, 1, 2, 3, 4, 6])
                      RunButton(
                        runs: run,
                        onPressed: () => _addRuns(ref, run),
                        isEnabled: !innings.isCompleted,
                      ),
                  ],
                ).animate().fadeIn(delay: 200.ms),
                
                const SizedBox(height: 24),
                
                // Action Buttons
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    ActionButton(
                      label: 'Wicket',
                      icon: Icons.cancel,
                      onPressed: innings.isCompleted
                          ? () {}
                          : () => _addWicket(context, ref),
                      backgroundColor: AppColors.error,
                      isEnabled: !innings.isCompleted,
                    ),
                    ActionButton(
                      label: 'Extras',
                      icon: Icons.more_horiz,
                      onPressed: innings.isCompleted
                          ? () {}
                          : () => _showExtrasDialog(context, ref),
                      backgroundColor: AppColors.warning,
                      isEnabled: !innings.isCompleted,
                    ),
                    ActionButton(
                      label: 'End Innings',
                      icon: Icons.stop_circle,
                      onPressed: () => _endInnings(context, ref),
                      backgroundColor: AppColors.accentOrange,
                    ),
                  ],
                ).animate().fadeIn(delay: 250.ms),
                
                const SizedBox(height: 24),
                
                // Summary Button
                ActionButton(
                  label: 'View Summary',
                  icon: Icons.analytics,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const MatchSummaryScreen(),
                      ),
                    );
                  },
                  backgroundColor: AppColors.accentBlue,
                  isLarge: true,
                ).animate().fadeIn(delay: 300.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatsRow(BuildContext context, innings) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _StatCard(
          label: 'Fours',
          value: innings.fours.toString(),
          icon: Icons.looks_4,
          color: AppColors.accentBlue,
        ),
        _StatCard(
          label: 'Sixes',
          value: innings.sixes.toString(),
          icon: Icons.looks_6,
          color: AppColors.accentOrange,
        ),
        _StatCard(
          label: 'Extras',
          value: innings.extras.toString(),
          icon: Icons.add_circle_outline,
          color: AppColors.warning,
        ),
      ],
    );
  }

  void _addRuns(WidgetRef ref, int runs) {
    ref.read(matchProvider.notifier).addBall(
          runs: runs,
          commentary: FormatHelper.generateCommentary(runs),
        );
  }

  void _addWicket(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Wicket'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Select dismissal type:'),
            const SizedBox(height: 16),
            ...WicketTypes.all.map((type) => ListTile(
                  title: Text(type),
                  onTap: () {
                    Navigator.pop(context);
                    ref.read(matchProvider.notifier).addBall(
                          runs: 0,
                          isWicket: true,
                          wicketType: type,
                          commentary: 'OUT! $type',
                        );
                  },
                )),
          ],
        ),
      ),
    );
  }

  void _showExtrasDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (_) => ExtrasDialog(
        onExtra: (runs, isWide, isNoBall, isBye, isLegBye) {
          ref.read(matchProvider.notifier).addBall(
                runs: runs,
                isWide: isWide,
                isNoBall: isNoBall,
                isBye: isBye,
                isLegBye: isLegBye,
              );
        },
      ),
    );
  }

  void _endInnings(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('End Innings'),
        content: const Text('Are you sure you want to end this innings?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              ref.read(matchProvider.notifier).endInnings();
              Navigator.pop(context);
            },
            child: const Text('End'),
          ),
        ],
      ),
    );
  }

  void _showMenu(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.refresh, color: AppColors.warning),
            title: const Text('Reset Match'),
            onTap: () {
              Navigator.pop(context);
              _confirmReset(context, ref);
            },
          ),
          ListTile(
            leading: const Icon(Icons.home, color: AppColors.accentBlue),
            title: const Text('Back to Home'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  void _confirmReset(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Match'),
        content: const Text(
          'This will delete all match data. Are you sure?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              ref.read(matchProvider.notifier).resetMatch();
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withOpacity(0.2), color.withOpacity(0.1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
