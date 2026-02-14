import 'package:flutter/material.dart';
import '/Models/defensive_data.dart';
import 'package:provider/provider.dart';
import '/Services/defensive_services.dart';
import '/Services/team_services.dart';
import '/Controllers/defensive_controller.dart';
import '/Models/options_data.dart'; // Import your OptionsViewModel

class AddDefensivePlayDialog extends StatefulWidget {
  final DefensiveDataService defensiveDataService = DefensiveDataService();
  final TeamDataService teamControl = TeamDataService();
  late Future<String?> teamId;

  AddDefensivePlayDialog({Key? key}) : super(key: key);

  @override
  _AddDefensivePlayDialogState createState() => _AddDefensivePlayDialogState();
}

class _AddDefensivePlayDialogState extends State<AddDefensivePlayDialog> {
  final _formKey = GlobalKey<FormState>();
  late Future<String?> teamIdFuture = widget.teamControl.getCurrTeamID();

  // Controllers for defensive play input fields
  final TextEditingController _schemeController = TextEditingController();
  final TextEditingController _boxController = TextEditingController();
  final TextEditingController _frontController = TextEditingController();
  final TextEditingController _stuntController = TextEditingController();
  final TextEditingController _blitzController = TextEditingController();
  final TextEditingController _coverageController = TextEditingController();
  final TextEditingController _specialController = TextEditingController();

  // Option lists to be populated dynamically.
  List<String> _schemeOptions = [];
  List<String> _boxOptions = [];
  List<String> _frontOptions = [];
  List<String> _stuntOptions = [];
  List<String> _blitzOptions = [];
  List<String> _coverageOptions = [];
  List<String> _specialOptions = [];

  bool _isLoadingOptions = true;
  String? _teamId;

  final OptionsViewModel _optionsViewModel = OptionsViewModel();

  @override
  void initState() {
    super.initState();
    _fetchOptions();
  }

  @override
  void dispose() {
    _schemeController.dispose();
    _boxController.dispose();
    _frontController.dispose();
    _stuntController.dispose();
    _blitzController.dispose();
    _coverageController.dispose();
    _specialController.dispose();
    super.dispose();
  }

  Future<void> _fetchOptions() async {
    // First, obtain the team id.
    _teamId = await widget.teamControl.getCurrTeamID();

    if (_teamId != null && _teamId!.isNotEmpty) {
      final options = await _optionsViewModel.getDefensiveOptions(_teamId!);
      setState(() {
        _schemeOptions = options['scheme'] ?? [];
        _boxOptions = options['box'] ?? [];
        _frontOptions = options['front'] ?? [];
        _stuntOptions = options['stunt'] ?? [];
        _blitzOptions = options['blitz'] ?? [];
        _coverageOptions = options['coverage'] ?? [];
        _specialOptions = options['special'] ?? [];
        _isLoadingOptions = false;
      });
    } else {
      setState(() {
        _isLoadingOptions = false;
      });
    }
  }

  Future<void> _saveDefensivePlay() async {
    if (_formKey.currentState!.validate()) {
      String? resolvedTeamId = await teamIdFuture;
      final newPlay = DefensiveData(
        scheme: _schemeController.text.trim(),
        box: _boxController.text.trim(),
        front: _frontController.text.trim(),
        stunt: _stuntController.text.trim(),
        blitz: _blitzController.text.trim(),
        coverage: _coverageController.text.trim(),
        special: _specialController.text.trim(),
        team_id: resolvedTeamId ?? '',
      );

      try {
        await widget.defensiveDataService.createDefensivePlay(newPlay);
        Provider.of<DefensiveController>(context, listen: false)
            .fetchDefensiveData();
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Defensive Play Saved Successfully!')),
        );
      } catch (e) {
        print('Error creating defensive play: $e');
        Navigator.of(context).pop();
      }
    }
  }

  /// Helper method that builds an autocomplete field.
  /// The user can select a suggestion or type a custom value.
  Widget _buildAutoCompleteField(
      TextEditingController controller, String label, List<String> options,
      [bool isRequired = false]) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Autocomplete<String>(
        optionsBuilder: (TextEditingValue textEditingValue) {
          // When the field is empty, show all options.
          if (textEditingValue.text == '') {
            return options;
          }
          return options.where((String option) =>
              option.toLowerCase().contains(textEditingValue.text.toLowerCase()));
        },
        optionsViewBuilder: (BuildContext context,
            AutocompleteOnSelected<String> onSelected, Iterable<String> options) {
          return Align(
            alignment: Alignment.topLeft,
            child: Material(
              elevation: 4.0,
              child: Container(
                width: 150, // Fixed width for the dropdown
                height: 100,
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: options.length,
                  itemBuilder: (BuildContext context, int index) {
                    final String option = options.elementAt(index);
                    return ListTile(
                      title: Text(
                        option,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        onSelected(option);
                      },
                    );
                  },
                ),
              ),
            ),
          );
        },
        onSelected: (String selection) {
          controller.text = selection;
        },
        fieldViewBuilder: (BuildContext context,
            TextEditingController textEditingController,
            FocusNode focusNode,
            VoidCallback onFieldSubmitted) {
          return TextFormField(
            controller: textEditingController,
            focusNode: focusNode,
            onChanged: (value) {
              // Update the external controller with every change.
              controller.text = value;
            },
            decoration: InputDecoration(
              labelText: label,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
            validator: isRequired
                ? (value) =>
                    (value == null || value.isEmpty) ? 'Please enter $label' : null
                : null,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: const Text(
        'Add New Defensive Play',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: _isLoadingOptions
          ? const SizedBox(
              height: 150,
              child: Center(child: CircularProgressIndicator()),
            )
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildAutoCompleteField(
                          _schemeController, 'Scheme', _schemeOptions, true),
                      _buildAutoCompleteField(
                          _boxController, 'Box', _boxOptions, true),
                      _buildAutoCompleteField(
                          _frontController, 'Front', _frontOptions, true),
                      _buildAutoCompleteField(
                          _stuntController, 'Stunt', _stuntOptions, true),
                      _buildAutoCompleteField(
                          _blitzController, 'Blitz', _blitzOptions, true),
                      _buildAutoCompleteField(
                          _coverageController, 'Coverage', _coverageOptions, true),
                      _buildAutoCompleteField(
                          _specialController, 'Special', _specialOptions),
                    ],
                  ),
                ),
              ),
            ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel', style: TextStyle(color: Colors.red)),
        ),
        ElevatedButton(
          onPressed: _saveDefensivePlay,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
