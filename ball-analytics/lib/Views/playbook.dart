import 'package:flutter/material.dart';
import 'package:landingpages/Models/defensive_data.dart';
import 'package:provider/provider.dart';
import '/Controllers/offensive_controller.dart';
import '/Controllers/defensive_controller.dart'; // defensive controller import
import '/Widgets/appnavbar.dart';
import '/Widgets/add_a_play.dart';
import '/Widgets/add_a_defensive_play.dart';
import '/Widgets/add_a_component.dart';
import '/Widgets/add_a_defensive_component.dart';
import '/Models/offensive_data.dart';

class PlaybookPage extends StatefulWidget {
  const PlaybookPage({Key? key}) : super(key: key);

  @override
  _PlaybookPageState createState() => _PlaybookPageState();
}

class _PlaybookPageState extends State<PlaybookPage> {
  // Use a boolean to determine which view is active: true = offense, false = defense.
  bool _isOffense = true;
  // For the ToggleButtons, we maintain a list of booleans.
  List<bool> _selectedToggle = [true, false];

  @override
  Widget build(BuildContext context) {
  return Scaffold(
    body: Column(
      children: [
        // Custom AppNavbar at the top
        const AppNavbar(),

        // Toggle Switch Section
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Align(
            alignment: Alignment.centerRight,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.blueGrey.shade50, // Light background
              ),
              child: ToggleButtons(
                borderRadius: BorderRadius.circular(12),
                constraints: const BoxConstraints(minHeight: 48, minWidth: 100),
                isSelected: _selectedToggle,
                color: Colors.black87,
                selectedColor: Colors.white,
                fillColor: Colors.blueAccent, // Highlight color
                borderColor: Colors.blueGrey.shade300,
                selectedBorderColor: Colors.blueAccent,
                onPressed: (index) {
                  setState(() {
                    for (int i = 0; i < _selectedToggle.length; i++) {
                      _selectedToggle[i] = i == index;
                    }
                    _isOffense = index == 0;
                  });
                },
                children: const [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('Offense', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('Defense', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        // Main View Section
        Expanded(
            child: _isOffense ? _buildOffensiveView() : _buildDefensiveView(),
        ),
      ],
    ),
  );
}


Widget _buildOffensiveView() {
  return ChangeNotifierProvider<OffensiveController>(
    create: (_) => OffensiveController()..fetchOffensiveData(),
    child: Consumer<OffensiveController>(
      builder: (context, controller, child) {
        return SingleChildScrollView(
          child: Column(
            children: [
              // Offensive DataTable with improved style
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columnSpacing: 24,
                    horizontalMargin: 16,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    columns: const [
                      DataColumn(label: Text('Personnel')),
                      DataColumn(label: Text('Formation')),
                      DataColumn(label: Text('Adjustment')),
                      DataColumn(label: Text('Shift')),
                      DataColumn(label: Text('Motion')),
                      DataColumn(label: Text('Run')),
                      DataColumn(label: Text('Protection')),
                      DataColumn(label: Text('Pass')),
                      DataColumn(label: Text('Special')),
                      DataColumn(label: Text('Actions')),
                    ],
                    rows: controller.offense.isNotEmpty
                        ? controller.offense.map((play) {
                            return DataRow(
                              color: MaterialStateProperty.resolveWith<Color>(
                                  (Set<MaterialState> states) {
                                return states.contains(MaterialState.selected)
                                    ? Colors.blueAccent.withOpacity(0.2)
                                    : Colors.transparent;
                              }),
                              cells: [
                                DataCell(Text(play?.personnel ?? '')),
                                DataCell(Text(play?.formation ?? '')),
                                DataCell(Text(play?.adjustment ?? '')),
                                DataCell(Text(play?.shift ?? '')),
                                DataCell(Text(play?.motion ?? '')),
                                DataCell(Text(play?.run ?? '')),
                                DataCell(Text(play?.protection ?? '')),
                                DataCell(Text(play?.pass ?? '')),
                                DataCell(Text(play?.special ?? '')),
                                DataCell(
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.edit, color: Colors.blue),
                                        onPressed: () {
                                          _showEditDialog(context, play!, controller);
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete, color: Colors.red),
                                        onPressed: () {
                                          showDialog(
                                            context: context,
                                            builder: (ctx) {
                                              return AlertDialog(
                                                title: const Text('Delete Play'),
                                                content: const Text('Are you sure you want to delete this play?'),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () => Navigator.of(ctx).pop(),
                                                    child: const Text('Cancel'),
                                                  ),
                                                  ElevatedButton(
                                                    onPressed: () async {
                                                      await controller.deletePlay(play!.id!);
                                                      Navigator.of(ctx).pop();
                                                    },
                                                    child: const Text('Delete'),
                                                  ),
                                                ],
                                              );
                                            },
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          }).toList()
                        : [],
                  ),
                ),
              ),
              // Buttons for adding a play or component
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (ctx) => AddPlayDialog(),
                        ).then((_) {
                          controller.fetchOffensiveData();
                        });
                      },
                      child: const Text('Add Play'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        backgroundColor: Colors.deepOrangeAccent, // Harmonious color
                        elevation: 5,
                        shadowColor: Colors.deepOrange.withOpacity(0.5),
                      ),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AddComponentDialog(),
                        );
                      },
                      child: const Text('Add Component'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        backgroundColor: Colors.teal, // Harmonious color
                        elevation: 5,
                        shadowColor: Colors.teal.withOpacity(0.5),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}

Widget _buildDefensiveView() {
  return ChangeNotifierProvider<DefensiveController>(
    create: (_) => DefensiveController()..fetchDefensiveData(),
    child: Consumer<DefensiveController>(
      builder: (context, controller, child) {
        return SingleChildScrollView(
          child: Column(
            children: [
              // Defensive DataTable with improved style
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columnSpacing: 24,
                    horizontalMargin: 16,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    columns: const [
                      DataColumn(label: Text('Scheme')),
                      DataColumn(label: Text('Box')),
                      DataColumn(label: Text('Front')),
                      DataColumn(label: Text('Stunt')),
                      DataColumn(label: Text('Blitz')),
                      DataColumn(label: Text('Coverage')),
                      DataColumn(label: Text('Special')),
                      DataColumn(label: Text('Actions')),
                    ],
                    rows: controller.defense.isNotEmpty
                        ? controller.defense.map((play) {
                            return DataRow(
                              color: MaterialStateProperty.resolveWith<Color>(
                                  (Set<MaterialState> states) {
                                return states.contains(MaterialState.selected)
                                    ? Colors.blueAccent.withOpacity(0.2)
                                    : Colors.transparent;
                              }),
                              cells: [
                                DataCell(Text(play?.scheme ?? '')),
                                DataCell(Text(play?.box ?? '')),
                                DataCell(Text(play?.front ?? '')),
                                DataCell(Text(play?.stunt ?? '')),
                                DataCell(Text(play?.blitz ?? '')),
                                DataCell(Text(play?.coverage ?? '')),
                                DataCell(Text(play?.special ?? '')),
                                DataCell(
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.edit, color: Colors.blue),
                                        onPressed: () {
                                          _showEditDefensiveDialog(context, play!, controller);
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete, color: Colors.red),
                                        onPressed: () {
                                          showDialog(
                                            context: context,
                                            builder: (ctx) {
                                              return AlertDialog(
                                                title: const Text('Delete Play'),
                                                content: const Text('Are you sure you want to delete this play?'),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () => Navigator.of(ctx).pop(),
                                                    child: const Text('Cancel'),
                                                  ),
                                                  ElevatedButton(
                                                    onPressed: () async {
                                                      await controller.deletePlay(play!.id!);
                                                      Navigator.of(ctx).pop();
                                                    },
                                                    child: const Text('Delete'),
                                                  ),
                                                ],
                                              );
                                            },
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          }).toList()
                        : [],
                  ),
                ),
              ),
              // Buttons for adding a play or component
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (ctx) => AddDefensivePlayDialog(),
                        ).then((_) {
                          controller.fetchDefensiveData();
                        });
                      },
                      child: const Text('Add Play'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        backgroundColor: Colors.deepOrangeAccent, // Harmonious color
                        elevation: 5,
                        shadowColor: Colors.deepOrange.withOpacity(0.5),
                      ),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AddDefensiveComponentDialog(),
                        );
                      },
                      child: const Text('Add Component'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        backgroundColor: Colors.teal, // Harmonious color
                        elevation: 5,
                        shadowColor: Colors.teal.withOpacity(0.5),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}


  // Editing dialog for offensive plays.
  void _showEditDialog(BuildContext context, OffensiveData play, dynamic controller) {
    TextEditingController personnelController = TextEditingController(text: play.personnel ?? '');
    TextEditingController formationController = TextEditingController(text: play.formation ?? '');
    TextEditingController adjustmentController = TextEditingController(text: play.adjustment ?? '');
    TextEditingController shiftController = TextEditingController(text: play.shift ?? '');
    TextEditingController motionController = TextEditingController(text: play.motion ?? '');
    TextEditingController runController = TextEditingController(text: play.run ?? '');
    TextEditingController protectionController = TextEditingController(text: play.protection ?? '');
    TextEditingController passController = TextEditingController(text: play.pass ?? '');
    TextEditingController specialController = TextEditingController(text: play.special ?? '');

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Edit Play'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(controller: personnelController, decoration: const InputDecoration(labelText: 'Personnel')),
                TextFormField(controller: formationController, decoration: const InputDecoration(labelText: 'Formation')),
                TextFormField(controller: adjustmentController, decoration: const InputDecoration(labelText: 'Adjustment')),
                TextFormField(controller: shiftController, decoration: const InputDecoration(labelText: 'Shift')),
                TextFormField(controller: motionController, decoration: const InputDecoration(labelText: 'Motion')),
                TextFormField(controller: runController, decoration: const InputDecoration(labelText: 'Run')),
                TextFormField(controller: protectionController, decoration: const InputDecoration(labelText: 'Protection')),
                TextFormField(controller: passController, decoration: const InputDecoration(labelText: 'Pass')),
                TextFormField(controller: specialController, decoration: const InputDecoration(labelText: 'Special')),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                 play.personnel= personnelController.text;
                 play.formation = formationController.text;
                 play.adjustment = adjustmentController.text;
                 play.shift = shiftController.text;
                 play.motion = motionController.text;
                 play.run = runController.text;
                 play.protection = protectionController.text;
                 play.pass = passController.text;
                 play.special = specialController.text;
                
                await controller.createOrUpdateOffensivePlay(play);
                Navigator.of(ctx).pop();
                //Provider.of<OffensiveController>(context, listen: false).fetchOffensiveData();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  // Editing dialog for defensive plays.
  void _showEditDefensiveDialog(BuildContext context, DefensiveData play, dynamic controller) {
    TextEditingController schemeController = TextEditingController(text: play.scheme ?? '');
    TextEditingController boxController = TextEditingController(text: play.box ?? '');
    TextEditingController frontController = TextEditingController(text: play.front ?? '');
    TextEditingController stuntController = TextEditingController(text: play.stunt ?? '');
    TextEditingController blitzController = TextEditingController(text: play.blitz ?? '');
    TextEditingController coverageController = TextEditingController(text: play.coverage ?? '');
    TextEditingController specialController = TextEditingController(text: play.special ?? '');

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Edit Defensive Play'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(controller: schemeController, decoration: const InputDecoration(labelText: 'Scheme')),
                TextFormField(controller: boxController, decoration: const InputDecoration(labelText: 'Box')),
                TextFormField(controller: frontController, decoration: const InputDecoration(labelText: 'Front')),
                TextFormField(controller: stuntController, decoration: const InputDecoration(labelText: 'Stunt')),
                TextFormField(controller: blitzController, decoration: const InputDecoration(labelText: 'Blitz')),
                TextFormField(controller: coverageController, decoration: const InputDecoration(labelText: 'Coverage')),
                TextFormField(controller: specialController, decoration: const InputDecoration(labelText: 'Special')),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                play.scheme = schemeController.text;
                play.box = boxController.text;
                play.front = frontController.text;
                play.stunt = stuntController.text;
                play.blitz = blitzController.text;
                play.coverage = coverageController.text;
                play.special = specialController.text;
                await controller.createOrUpdateDefensivePlay(play);
                Navigator.of(ctx).pop();
                
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
