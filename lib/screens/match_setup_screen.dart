import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/match_provider.dart';
import '../constants/app_constants.dart';
import '../widgets/action_button.dart';
import 'scoring_screen.dart';

class MatchSetupScreen extends ConsumerStatefulWidget {
  const MatchSetupScreen({super.key});

  @override
  ConsumerState<MatchSetupScreen> createState() => _MatchSetupScreenState();
}

class _MatchSetupScreenState extends ConsumerState<MatchSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _teamAController = TextEditingController(text: 'Team A');
  final _teamBController = TextEditingController(text: 'Team B');
  final _matchTitleController = TextEditingController();
  int _selectedOvers = 20;
  String? _battingFirst;

  @override
  void dispose() {
    _teamAController.dispose();
    _teamBController.dispose();
    _matchTitleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Match Setup'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.darkGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.largePadding),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.sports_cricket,
                    size: 80,
                    color: AppColors.primaryGreen,
                  ).animate().scale(
                        duration: AppConstants.mediumAnimation,
                        curve: Curves.elasticOut,
                      ),
                  const SizedBox(height: 24),
                  
                  Text(
                    'Setup New Match',
                    style: Theme.of(context).textTheme.displaySmall,
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(),
                  
                  const SizedBox(height: 32),
                  
                  // Match Title
                  TextFormField(
                    controller: _matchTitleController,
                    decoration: const InputDecoration(
                      labelText: 'Match Title (Optional)',
                      hintText: 'e.g., Final Match',
                      prefixIcon: Icon(Icons.title),
                    ),
                  ).animate().slideX(begin: -0.2, delay: 100.ms),
                  
                  const SizedBox(height: 20),
                  
                  // Team A
                  TextFormField(
                    controller: _teamAController,
                    decoration: const InputDecoration(
                      labelText: 'Team A Name',
                      prefixIcon: Icon(Icons.group),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter team name';
                      }
                      return null;
                    },
                  ).animate().slideX(begin: -0.2, delay: 150.ms),
                  
                  const SizedBox(height: 20),
                  
                  // Team B
                  TextFormField(
                    controller: _teamBController,
                    decoration: const InputDecoration(
                      labelText: 'Team B Name',
                      prefixIcon: Icon(Icons.group),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter team name';
                      }
                      return null;
                    },
                  ).animate().slideX(begin: -0.2, delay: 200.ms),
                  
                  const SizedBox(height: 24),
                  
                  // Overs Selection
                  Text(
                    'Overs Per Innings',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                  const SizedBox(height: 12),
                  
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [5, 10, 15, 20, 50].map((overs) {
                      final isSelected = _selectedOvers == overs;
                      return ChoiceChip(
                        label: Text('$overs Overs'),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            _selectedOvers = overs;
                          });
                        },
                        selectedColor: AppColors.primaryGreen,
                        backgroundColor: AppColors.backgroundLight,
                        labelStyle: TextStyle(
                          color: isSelected
                              ? AppColors.textPrimary
                              : AppColors.textSecondary,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.normal,
                        ),
                      );
                    }).toList(),
                  ).animate().fadeIn(delay: 250.ms),
                  
                  const SizedBox(height: 24),
                  
                  // Toss Selection
                  Text(
                    'Who Bats First?',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                  const SizedBox(height: 12),
                  
                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          title: Text(_teamAController.text.isEmpty
                              ? 'Team A'
                              : _teamAController.text),
                          value: 'teamA',
                          groupValue: _battingFirst,
                          onChanged: (value) {
                            setState(() {
                              _battingFirst = value;
                            });
                          },
                          activeColor: AppColors.primaryGreen,
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          title: Text(_teamBController.text.isEmpty
                              ? 'Team B'
                              : _teamBController.text),
                          value: 'teamB',
                          groupValue: _battingFirst,
                          onChanged: (value) {
                            setState(() {
                              _battingFirst = value;
                            });
                          },
                          activeColor: AppColors.primaryGreen,
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 300.ms),
                  
                  const SizedBox(height: 32),
                  
                  // Start Match Button
                  ActionButton(
                    label: 'Start Match',
                    icon: Icons.play_circle_filled,
                    onPressed: _startMatch,
                    backgroundColor: AppColors.primaryGreen,
                    isLarge: true,
                    isEnabled: _battingFirst != null,
                  ).animate().slideY(begin: 0.3, delay: 350.ms),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _startMatch() {
    if (_formKey.currentState!.validate() && _battingFirst != null) {
      final teamA = _teamAController.text.trim();
      final teamB = _teamBController.text.trim();
      final matchTitle = _matchTitleController.text.trim().isEmpty
          ? '$teamA vs $teamB'
          : _matchTitleController.text.trim();
      final battingTeam = _battingFirst == 'teamA' ? teamA : teamB;

      // Create match
      ref.read(matchProvider.notifier).createNewMatch(
            teamA: teamA,
            teamB: teamB,
            matchTitle: matchTitle,
            oversPerInnings: _selectedOvers,
          );

      // Start first innings
      ref.read(matchProvider.notifier).startInnings(battingTeam);

      // Navigate to scoring screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const ScoringScreen(),
        ),
      );
    }
  }
}
