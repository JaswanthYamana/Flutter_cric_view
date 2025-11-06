import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/match_provider.dart';
import '../constants/app_constants.dart';
import '../utils/format_helper.dart';
import '../widgets/score_card.dart';

class MatchSummaryScreen extends ConsumerWidget {
  const MatchSummaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final match = ref.watch(matchProvider);

    if (match == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Match Summary')),
        body: const Center(child: Text('No match data available')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Match Summary'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.darkGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Match Title
                Text(
                  match.matchTitle,
                  style: Theme.of(context).textTheme.displaySmall,
                  textAlign: TextAlign.center,
                ).animate().fadeIn(),
                
                const SizedBox(height: 8),
                
                Text(
                  FormatHelper.formatDateTime(match.startTime),
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ).animate().fadeIn(delay: 100.ms),
                
                const SizedBox(height: 24),
                
                // First Innings
                if (match.innings1 != null) ...[
                  _buildInningsSummary(
                    context,
                    match.innings1!,
                    'First Innings',
                  ).animate().slideX(begin: -0.2, delay: 150.ms),
                  const SizedBox(height: 24),
                ],
                
                // Second Innings
                if (match.innings2 != null) ...[
                  _buildInningsSummary(
                    context,
                    match.innings2!,
                    'Second Innings',
                  ).animate().slideX(begin: 0.2, delay: 200.ms),
                  const SizedBox(height: 24),
                ],
                
                // Match Result
                if (match.isCompleted && match.winner != null) ...[
                  Container(
                    padding: const EdgeInsets.all(AppConstants.largePadding),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.accentGold, AppColors.accentOrange],
                      ),
                      borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.accentGold.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.emoji_events,
                          size: 48,
                          color: AppColors.textPrimary,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          match.matchSummary,
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ).animate().scale(delay: 250.ms, duration: AppConstants.longAnimation),
                ],
                
                const SizedBox(height: 32),
                
                // Statistics
                _buildStatistics(context, match).animate().fadeIn(delay: 300.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInningsSummary(BuildContext context, innings, String title) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.padding),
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
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.accentGold,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            innings.teamName,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          
          ScoreCard(
            runs: innings.totalRuns,
            wickets: innings.wickets,
            overs: FormatHelper.formatOvers(
              innings.currentOvers,
              innings.currentBalls,
            ),
            runRate: innings.runRate,
          ),
          
          const SizedBox(height: 16),
          
          // Stats Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStat(context, 'Fours', innings.fours.toString()),
              _buildStat(context, 'Sixes', innings.sixes.toString()),
              _buildStat(context, 'Extras', innings.extras.toString()),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Projected Score
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Projected Score:',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Text(
                innings.projectedScore.toStringAsFixed(0),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.accentBlue,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStat(BuildContext context, String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.primaryGreenLight,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildStatistics(BuildContext context, match) {
    final totalRuns = (match.innings1?.totalRuns ?? 0) + 
                      (match.innings2?.totalRuns ?? 0);
    final totalWickets = (match.innings1?.wickets ?? 0) + 
                         (match.innings2?.wickets ?? 0);
    final totalBalls = (match.innings1?.balls.length ?? 0) + 
                       (match.innings2?.balls.length ?? 0);

    return Container(
      padding: const EdgeInsets.all(AppConstants.padding),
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
          Text(
            'Match Statistics',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.accentGold,
                ),
          ),
          const SizedBox(height: 16),
          
          _buildStatRow(context, 'Total Runs', totalRuns.toString()),
          const SizedBox(height: 8),
          _buildStatRow(context, 'Total Wickets', totalWickets.toString()),
          const SizedBox(height: 8),
          _buildStatRow(context, 'Total Balls', totalBalls.toString()),
          
          if (match.endTime != null) ...[
            const SizedBox(height: 8),
            _buildStatRow(
              context,
              'Duration',
              FormatHelper.formatDuration(
                match.endTime!.difference(match.startTime),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatRow(BuildContext context, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.primaryGreenLight,
              ),
        ),
      ],
    );
  }
}
