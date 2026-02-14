// add_a_component.dart (FOLDER LOCATION)
// Add Component Dialog Widget: START

import 'package:flutter/material.dart';
import '/Services/offensive_services.dart';
import '/Services/team_services.dart';

class AddComponentDialog extends StatefulWidget {
  final OffensiveDataService offensiveDataService = OffensiveDataService();
  final TeamDataService teamcontrol = TeamDataService();

  AddComponentDialog({Key? key}) : super(key: key);

  @override
  _AddComponentDialogState createState() => _AddComponentDialogState();
}

class _AddComponentDialogState extends State<AddComponentDialog> {
  String? selectedComponent;
  final TextEditingController textController = TextEditingController();
  bool isButtonEnabled = false;
  String? teamId;

  final List<String> componentOptions = [
    'Personnel',
    'Formation',
    'Adjustment',
    'Shift',
    'Motion',
    'Run',
    'Protection',
    'Pass',
    'Special'
  ];

  @override
  void initState() {
    super.initState();
    _fetchTeamID();
    textController.addListener(_updateButtonState);
  }

  /// Fetch the team ID for the logged-in user
  Future<void> _fetchTeamID() async {
    teamId = await widget.teamcontrol.getCurrTeamID();
  }

  /// Enable/disable button based on input
  void _updateButtonState() {
    setState(() {
      isButtonEnabled = selectedComponent != null && textController.text.trim().isNotEmpty;
    });
  }

  /// Add Component to Supabase
  Future<void> _addComponent() async {
    if (!isButtonEnabled || teamId == null) return;

    String componentValue = textController.text.trim();
    
    try {
      await widget.offensiveDataService.addComponent(
        (selectedComponent!).toLowerCase(),
        componentValue,
        teamId!,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$selectedComponent: $componentValue added successfully!')),
      );

      textController.clear();
    } catch (e) {
      print('Error adding component: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$selectedComponent: $componentValue already exists!')),
      );
      textController.clear();
    }
  }

  @override
  void dispose() {
    textController.removeListener(_updateButtonState);
    textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: const Text(
        'Add Component',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<String>(
            value: selectedComponent,
            decoration: InputDecoration(
              labelText: 'Select Component',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
            items: componentOptions.map((component) {
              return DropdownMenuItem(
                value: component,
                child: Text(component),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                selectedComponent = value;
                _updateButtonState();
              });
            },
          ),
          const SizedBox(height: 12),
          TextField(
            controller: textController,
            decoration: InputDecoration(
              labelText: 'Enter details',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close', style: TextStyle(color: Colors.red)),
        ),
        ElevatedButton(
          onPressed: isButtonEnabled ? _addComponent : null,
          child: const Text('Add'),
        ),
      ],
    );
  }
}
