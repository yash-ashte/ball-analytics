import 'package:flutter/material.dart';
import '/Models/schedule_data.dart';
import '/Services/schedule_services.dart';

/// A widget that shows an AlertDialog to add a new game to the schedule.
class AddScheduleDialog extends StatefulWidget {
  final ScheduleService scheduleService;
  final VoidCallback onScheduleAdded;

  const AddScheduleDialog({
    Key? key,
    required this.scheduleService,
    required this.onScheduleAdded,
  }) : super(key: key);

  @override
  _AddScheduleDialogState createState() => _AddScheduleDialogState();
}

class _AddScheduleDialogState extends State<AddScheduleDialog> {
  final TextEditingController _opponentCtrl = TextEditingController();
  final TextEditingController _locationCtrl = TextEditingController();
  final TextEditingController _resultCtrl = TextEditingController();
  DateTime? _selectedDateTime;
  bool _homeAway = true; // Default to home

  Future<void> _pickDateTime(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (pickedTime != null) {
        setState(() {
          _selectedDateTime = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: const Text(
        'Add Game to Schedule',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTextField(_opponentCtrl, 'Opponent Name'),
              const SizedBox(height: 12),
              _buildDateTimePicker(context),
              const SizedBox(height: 12),
              _buildTextField(_locationCtrl, 'Location'),
              const SizedBox(height: 12),
              _buildHomeAwayToggle(),
              const SizedBox(height: 12),
              _buildTextField(_resultCtrl, 'Result'),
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
            if (_selectedDateTime == null) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Please select a date and time')),
              );
              return;
            }

            try {
              final scheduleData = ScheduleData(
                opponent: _opponentCtrl.text.trim(),
                date: _selectedDateTime,
                location: _locationCtrl.text.trim(),
                homeOrAway: _homeAway,
                result: _resultCtrl.text.trim(),
              );

              await widget.scheduleService.createSchedule(scheduleData);
              Navigator.of(context).pop();
              widget.onScheduleAdded();
            } catch (e) {
              print('Error creating schedule: $e');
              Navigator.of(context).pop();
            }
          },
          child: const Text('Add'),
        ),
      ],
    );
  }

  /// Helper function to create text fields with padding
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

  /// Widget for the date/time picker
  Widget _buildDateTimePicker(BuildContext context) {
    return GestureDetector(
      onTap: () => _pickDateTime(context),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.calendar_today, color: Colors.blueAccent),
            Expanded(
              child: Text(
                _selectedDateTime == null
                    ? 'Select Date & Time'
                    :'${_selectedDateTime!.toLocal()}'.split('.')[0],
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            Icon(Icons.arrow_drop_down, color: Colors.blueAccent),
          ],
        ),
      ),
    );
  }

  /// Toggle switch for Home/Away selection
  Widget _buildHomeAwayToggle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Game Location:  ', style: TextStyle(fontSize: 16)),
        Row(
          children: [
            const Text('Away'),
            Switch(
              value: _homeAway,
              onChanged: (val) {
                setState(() {
                  _homeAway = val;
                });
              },
            ),
            const Text('Home'),
          ],
        ),
      ],
    );
  }
}
