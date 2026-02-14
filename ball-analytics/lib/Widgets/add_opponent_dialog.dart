import 'package:flutter/material.dart';
import '/Models/opponent_data.dart';
import '/Services/opponent_services.dart';

/// A widget that shows an AlertDialog to create a new Opponent.
class AddOpponentDialog extends StatefulWidget {
  final OpponentService opponentService;
  final VoidCallback onOpponentAdded;

  const AddOpponentDialog({
    Key? key,
    required this.opponentService,
    required this.onOpponentAdded,
  }) : super(key: key);

  @override
  _AddOpponentDialogState createState() => _AddOpponentDialogState();
}

class _AddOpponentDialogState extends State<AddOpponentDialog> {
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _yearCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: const Text(
        'Create a New Opponent',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTextField(_nameCtrl, 'Opponent Name'),
              const SizedBox(height: 12),
              _buildTextField(_yearCtrl, 'Year'),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel', style: TextStyle(color: Colors.red)),
        ),
        ElevatedButton(
          onPressed: () async {
            if (_nameCtrl.text.trim().isEmpty || _yearCtrl.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Please fill in all fields')),
              );
              return;
            }

            final opponent = OpponentData(
              name: _nameCtrl.text.trim(),
              year: _yearCtrl.text.trim(),
            );

            try {
              await widget.opponentService.createOpponent(opponent);
              Navigator.of(context).pop();
              widget.onOpponentAdded();
            } catch (e) {
              print('Error creating opponent: $e');
              Navigator.of(context).pop();
            }
          },
          child: const Text('Create'),
        ),
      ],
    );
  }

  /// Helper function to create text fields with padding and rounded borders
  Widget _buildTextField(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
    );
  }
}
