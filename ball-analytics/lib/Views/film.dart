import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/Controllers/film_controller.dart'; // Your custom controller
import '/Widgets/appnavbar.dart'; // If you have a custom nav
import '/Models/game_data.dart'; // For referencing the model if needed

class FilmPage extends StatelessWidget {
  const FilmPage({Key? key}) : super(key: key);

  @override
Widget build(BuildContext context) {
  return ChangeNotifierProvider<FilmController>(
    create: (_) => FilmController()..initController(),
    child: Scaffold(
      body: Consumer<FilmController>(
        builder: (context, controller, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const AppNavbar(), // If you have a custom top nav
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left: Game Data
                    Expanded(
                      child: _buildGameDataSection(context, controller),
                    ),
                    const SizedBox(width: 16),

                    // Middle: Offensive Data
                    Expanded(
                      child: _buildOffenseDataSection(context, controller),
                    ),
                    const SizedBox(width: 16),

                    // Right: Defensive Data
                    Expanded(
                      child: _buildDefenseDataSection(context, controller),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => controller.savePlay(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF15415F),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Save Play'),
                ),
                const SizedBox(height: 20),
                // The bottom listing of all plays
                _buildSavedPlaysTable(controller),
              ],
            ),
          );
        },
      ),
    ),
  );
}

  // -------------------------------------------------------------
  // Left Column: Game Data
  // -------------------------------------------------------------
  Widget _buildGameDataSection(BuildContext context, FilmController c) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Game Data',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF15415F),
              ),
            ),
            const SizedBox(height: 12),

            // Play Number (auto-increment from controller)
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: c.playNumberCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Play #',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    controller: c.driveNumberCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Drive #',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            // Quarter with chips 1,2,3,4
            _buildQuarterChips(c),

            const SizedBox(height: 12),
            // Yardline (plus or minus) => we do two row approach
            _buildYardlineButtons(c),

            const SizedBox(height: 12),
            // Down => chips 1,2,3,4
            _buildDownChips(c),

            const SizedBox(height: 12),
            // Distance => chips 1-15 plus a textfield for bigger
            _buildDistanceChips(c),

            const SizedBox(height: 12),
            Row(
              children: [
                // Flag
                const Text('Flag? ', style: TextStyle(fontWeight: FontWeight.bold)),
                Switch(
                  value: c.flagValue,
                  onChanged: (val) {
                    c.flagValue = val;
                    c.notifyListeners();
                  },
                  activeColor: const Color(0xFF15415F),
                ),
              ],
            ),

            const SizedBox(height: 12),
            // Result dropdown
            DropdownButtonFormField<String>(
              isDense: true,
              decoration: const InputDecoration(
                labelText: 'Result',
                border: OutlineInputBorder(),
              ),
              value: c.selectedResult,
              items: const [
                DropdownMenuItem(value: 'Touchdown', child: Text('Touchdown')),
                DropdownMenuItem(value: 'Sack', child: Text('Sack')),
                DropdownMenuItem(value: 'Fumble', child: Text('Fumble')),
                DropdownMenuItem(value: 'Interception', child: Text('Interception')),
                DropdownMenuItem(value: 'First-Down', child: Text('First-Down')),
              ],
              onChanged: (val) {
                c.selectedResult = val;
                c.notifyListeners();
              },
            ),
          ],
        ),
      ),
    );
  }

  // Quarter => 1,2,3,4
  Widget _buildQuarterChips(FilmController c) {
    final quarters = [1, 2, 3, 4];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Quarter', style: TextStyle(fontWeight: FontWeight.bold)),
        Wrap(
          spacing: 8,
          children: quarters.map((q) {
            return ChoiceChip(
              label: Text(q.toString()),
              selected: c.quarterCtrl.text == q.toString(),
              onSelected: (_) {
                c.quarterCtrl.text = q.toString();
                c.notifyListeners();
              },
              selectedColor: const Color(0xFF15415F),
              labelStyle: TextStyle(
                color: c.quarterCtrl.text == q.toString() ? Colors.white : Colors.black,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // Yardline => plus or minus, and numbers 0-5 or 0-50?
  Widget _buildYardlineButtons(FilmController c) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Yardline', style: TextStyle(fontWeight: FontWeight.bold)),
        // Row for plus/minus
        Row(
          children: [
            ChoiceChip(
              label: const Text('+'),
              selected: c.yardlinePlus,
              onSelected: (val) {
                c.yardlinePlus = true;
                c.notifyListeners();
              },
              selectedColor: const Color(0xFF15415F),
              labelStyle: TextStyle(
                color: c.yardlinePlus ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(width: 8),
            ChoiceChip(
              label: const Text('-'),
              selected: !c.yardlinePlus,
              onSelected: (val) {
                c.yardlinePlus = false;
                c.notifyListeners();
              },
              selectedColor: const Color(0xFF15415F),
              labelStyle: TextStyle(
                color: !c.yardlinePlus ? Colors.white : Colors.black,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        // 2 rows of numbers 0-5 => or 0-50. Let's do the user’s request: 0-5 * 2 rows?
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [0, 1, 2, 3, 4, 5].map((num) {
            return ChoiceChip(
              label: Text(num.toString()),
              selected: c.yardlineNumber == num,
              onSelected: (_) {
                c.yardlineNumber = num;
                c.notifyListeners();
              },
              selectedColor: const Color(0xFF15415F),
              labelStyle: TextStyle(
                color: c.yardlineNumber == num ? Colors.white : Colors.black,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // Down => 1,2,3,4 chips
  Widget _buildDownChips(FilmController c) {
    final downs = [1, 2, 3, 4];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Down', style: TextStyle(fontWeight: FontWeight.bold)),
        Wrap(
          spacing: 8,
          children: downs.map((d) {
            return ChoiceChip(
              label: Text(d.toString()),
              selected: c.downCtrl.text == d.toString(),
              onSelected: (val) {
                c.downCtrl.text = d.toString();
                c.notifyListeners();
              },
              selectedColor: const Color(0xFF15415F),
              labelStyle: TextStyle(
                color: c.downCtrl.text == d.toString() ? Colors.white : Colors.black,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // Distance => 1-15 chips + textfield if bigger
  Widget _buildDistanceChips(FilmController c) {
    final distances = List.generate(15, (i) => i + 1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Distance', style: TextStyle(fontWeight: FontWeight.bold)),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: distances.map((dist) {
            return ChoiceChip(
              label: Text(dist.toString()),
              selected: c.distanceCtrl.text == dist.toString(),
              onSelected: (val) {
                c.distanceCtrl.text = dist.toString();
                c.notifyListeners();
              },
              selectedColor: const Color(0xFF15415F),
              labelStyle: TextStyle(
                color: c.distanceCtrl.text == dist.toString() ? Colors.white : Colors.black,
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 6),
        // If bigger than 15, let them type
        TextFormField(
          controller: c.distanceCustomCtrl,
          decoration: const InputDecoration(
            labelText: 'Custom Distance >15?',
            isDense: true,
            border: OutlineInputBorder(),
          ),
          keyboardType: TextInputType.number,
          onChanged: (_) {
            // If user typed something, override the chips
            c.distanceCtrl.text = c.distanceCustomCtrl.text;
            c.notifyListeners();
          },
        ),
      ],
    );
  }

  // -------------------------------------------------------------
  // Middle Column: Offensive Data
  // -------------------------------------------------------------
  Widget _buildOffenseDataSection(BuildContext context, FilmController c) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Offensive Data',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF15415F),
                ),
              ),
              const SizedBox(height: 12),

              // For each field, we do: label, textfield+add button, chip row
              _buildSearchBarWithChips(
                label: 'Personnel',
                textCtrl: c.personnelCtrl,
                chipList: c.personnelRecent,
                onAdd: c.addPersonnel,
              ),
              _buildSearchBarWithChips(
                label: 'Formation',
                textCtrl: c.formationCtrl,
                chipList: c.formationRecent,
                onAdd: c.addFormation,
              ),
              _buildSearchBarWithChips(
                label: 'Adjustment',
                textCtrl: c.adjustmentCtrl,
                chipList: c.adjustmentRecent,
                onAdd: c.addAdjustment,
              ),
              _buildSearchBarWithChips(
                label: 'Shift',
                textCtrl: c.shiftCtrl,
                chipList: c.shiftRecent,
                onAdd: c.addShift,
              ),
              _buildSearchBarWithChips(
                label: 'Motion',
                textCtrl: c.motionCtrl,
                chipList: c.motionRecent,
                onAdd: c.addMotion,
              ),
              _buildSearchBarWithChips(
                label: 'Run',
                textCtrl: c.runCtrl,
                chipList: c.runRecent,
                onAdd: c.addRun,
              ),
              _buildSearchBarWithChips(
                label: 'Protection',
                textCtrl: c.protectionCtrl,
                chipList: c.protectionRecent,
                onAdd: c.addProtection,
              ),
              _buildSearchBarWithChips(
                label: 'Pass',
                textCtrl: c.passCtrl,
                chipList: c.passRecent,
                onAdd: c.addPass,
              ),
              _buildSearchBarWithChips(
                label: 'Special Offense',
                textCtrl: c.specialOffenseCtrl,
                chipList: c.specialOffenseRecent,
                onAdd: c.addSpecialOffense,
              ),

              const SizedBox(height: 12),
              Row(
                children: [
                  const Text('Pass Completed?'),
                  Switch(
                    value: c.passCompletedValue,
                    onChanged: (val) {
                      c.passCompletedValue = val;
                      c.notifyListeners();
                    },
                    activeColor: const Color(0xFF15415F),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // -------------------------------------------------------------
  // Right Column: Defensive Data
  // -------------------------------------------------------------
  Widget _buildDefenseDataSection(BuildContext context, FilmController c) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Defensive Data',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF15415F),
                ),
              ),
              const SizedBox(height: 12),

              _buildSearchBarWithChips(
                label: 'Scheme',
                textCtrl: c.schemeCtrl,
                chipList: c.schemeRecent,
                onAdd: c.addScheme,
              ),
              _buildSearchBarWithChips(
                label: 'Box',
                textCtrl: c.boxCtrl,
                chipList: c.boxRecent,
                onAdd: c.addBox,
              ),
              _buildSearchBarWithChips(
                label: 'Front',
                textCtrl: c.frontCtrl,
                chipList: c.frontRecent,
                onAdd: c.addFront,
              ),
              _buildSearchBarWithChips(
                label: 'Stunt',
                textCtrl: c.stuntCtrl,
                chipList: c.stuntRecent,
                onAdd: c.addStunt,
              ),
              _buildSearchBarWithChips(
                label: 'Blitz',
                textCtrl: c.blitzCtrl,
                chipList: c.blitzRecent,
                onAdd: c.addBlitz,
              ),
              _buildSearchBarWithChips(
                label: 'Coverage',
                textCtrl: c.coverageCtrl,
                chipList: c.coverageRecent,
                onAdd: c.addCoverage,
              ),
              _buildSearchBarWithChips(
                label: 'Special Defense',
                textCtrl: c.specialDefenseCtrl,
                chipList: c.specialDefenseRecent,
                onAdd: c.addSpecialDefense,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // -------------------------------------------------------------
  // Bottom: Table of saved plays
  // -------------------------------------------------------------
  Widget _buildSavedPlaysTable(FilmController c) {
    if (c.plays.isEmpty) {
      return const Text('No plays saved yet.');
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: const [
          DataColumn(label: Text('Play#')),
          DataColumn(label: Text('Drive')),
          DataColumn(label: Text('Quarter')),
          DataColumn(label: Text('Down')),
          DataColumn(label: Text('Distance')),
          DataColumn(label: Text('Result')),
          DataColumn(label: Text('Personnel')),
          DataColumn(label: Text('Formation')),
          DataColumn(label: Text('Scheme')),
        ],
        rows: c.plays.map((GameData gd) {
          return DataRow(
            cells: [
              DataCell(Text(gd.playNumber?.toString() ?? '')),
              DataCell(Text(gd.driveNumber?.toString() ?? '')),
              DataCell(Text(gd.quarter?.toString() ?? '')),
              DataCell(Text(gd.down?.toString() ?? '')),
              DataCell(Text(gd.distance?.toString() ?? '')),
              DataCell(Text(gd.result ?? '')),
              
            ],
          );
        }).toList(),
      ),
    );
  }

  // -------------------------------------------------------------
  // Reusable “search + add” widget that creates chips
  // -------------------------------------------------------------
  Widget _buildSearchBarWithChips({
    required String label,
    required TextEditingController textCtrl,
    required List<String> chipList,
    required VoidCallback onAdd,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: textCtrl,
                decoration: InputDecoration(
                  hintText: 'Search or type $label...',
                  isDense: true,
                  border: const OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: onAdd,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF15415F),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Add'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: chipList.map((val) {
            return ActionChip(
              label: Text(val),
              onPressed: () {
                // If user taps the chip, we just put that text in the box
                textCtrl.text = val;
              },
              backgroundColor: const Color(0xFFE0E0E0),
              labelStyle: const TextStyle(color: Colors.black),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}