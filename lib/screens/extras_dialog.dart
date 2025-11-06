import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class ExtrasDialog extends StatefulWidget {
  final Function(int runs, bool isWide, bool isNoBall, bool isBye, bool isLegBye)
      onExtra;

  const ExtrasDialog({super.key, required this.onExtra});

  @override
  State<ExtrasDialog> createState() => _ExtrasDialogState();
}

class _ExtrasDialogState extends State<ExtrasDialog> {
  String? _selectedExtra;
  int _runs = 0;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Extras'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Select extra type:'),
          const SizedBox(height: 16),
          
          RadioListTile<String>(
            title: const Text('Wide'),
            value: 'wide',
            groupValue: _selectedExtra,
            onChanged: (value) {
              setState(() {
                _selectedExtra = value;
                _runs = 0;
              });
            },
            activeColor: AppColors.primaryGreen,
          ),
          
          RadioListTile<String>(
            title: const Text('No Ball'),
            value: 'noball',
            groupValue: _selectedExtra,
            onChanged: (value) {
              setState(() {
                _selectedExtra = value;
                _runs = 0;
              });
            },
            activeColor: AppColors.primaryGreen,
          ),
          
          RadioListTile<String>(
            title: const Text('Bye'),
            value: 'bye',
            groupValue: _selectedExtra,
            onChanged: (value) {
              setState(() {
                _selectedExtra = value;
                _runs = 1;
              });
            },
            activeColor: AppColors.primaryGreen,
          ),
          
          RadioListTile<String>(
            title: const Text('Leg Bye'),
            value: 'legbye',
            groupValue: _selectedExtra,
            onChanged: (value) {
              setState(() {
                _selectedExtra = value;
                _runs = 1;
              });
            },
            activeColor: AppColors.primaryGreen,
          ),
          
          if (_selectedExtra != null) ...[
            const SizedBox(height: 16),
            const Text('Runs scored:'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [0, 1, 2, 3, 4].map((runs) {
                return ChoiceChip(
                  label: Text(runs.toString()),
                  selected: _runs == runs,
                  onSelected: (selected) {
                    setState(() {
                      _runs = runs;
                    });
                  },
                  selectedColor: AppColors.primaryGreen,
                  backgroundColor: AppColors.backgroundLight,
                );
              }).toList(),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: _selectedExtra == null
              ? null
              : () {
                  widget.onExtra(
                    _runs,
                    _selectedExtra == 'wide',
                    _selectedExtra == 'noball',
                    _selectedExtra == 'bye',
                    _selectedExtra == 'legbye',
                  );
                  Navigator.pop(context);
                },
          child: const Text('Add'),
        ),
      ],
    );
  }
}
