// defensive_controller.dart (FOLDER LOCATION)
// Defensive Controller: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT PACKAGES AND MODELS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
// 1.1 IMPORT PACKAGES
import 'package:flutter/material.dart';
// 1.2 IMPORT MODELS
import '/Models/defensive_data.dart';
import '/Models/team_data.dart';

/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. CONTROLS LOGIC AND FUNCTIONS BEHIND DATA MODELS AND USER INTERFACE =-=-=-=-=-=-=-=-=-=-=-=-
// 2.1 Define Controller Class and Define Variables
class DefensiveController extends ChangeNotifier {
  // TextEditingControllers for team info
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController schemeController = TextEditingController();
  final TextEditingController boxController = TextEditingController();
  final TextEditingController frontController = TextEditingController();
  final TextEditingController stuntController = TextEditingController();
  final TextEditingController blitzController = TextEditingController();
  final TextEditingController coverageController = TextEditingController();
  final TextEditingController specialController = TextEditingController();

  // 2.2 Add Local State Variables (IMPORTED FROM DATA MODELS)
  DefensiveData? myDefense;
  String? teamId;
  String? defenseId;
  List<DefensiveData?> defense = <DefensiveData>[];

  // 2.3 Create View Model Instances
  final DefensiveViewModel defensiveViewModel = DefensiveViewModel();
  final MyTeamViewModel teamViewModel = MyTeamViewModel();

  // 2.4 FUNCTIONS: Fetch Data from SUPABASE (SUPABASE->SERVICES->MODELS->CONTROLLERS->UI)
  // 2.4.1 Fetches Defensive Data
  Future<void> fetchDefensiveData() async {
    try {
      teamId = await teamViewModel.getTeamID();
      defense = await defensiveViewModel.getDefensiveData(teamId ?? '');
      notifyListeners();
    } catch (e) {
      print('Error fetching Defensive data: $e');
    }
  }

  // 2.5 FUNCTIONS Creates or Updates to SUPABASE (UI->CONTROLLERS->MODELS->SERVICES->SUPABASE)
  // 2.5.1 Sends Team Data
  Future<void> createOrUpdateDefensivePlay(myDefense) async {
    

    try {
      if (myDefense == null) {
        final scheme = schemeController.text.trim();
        final box = boxController.text.trim();
        final front = frontController.text.trim();
        final stunt = stuntController.text.trim();
        final blitz = blitzController.text.trim();
        final coverage = coverageController.text.trim();
        final special = specialController.text.trim();
        final newDefense = await defensiveViewModel.createDefensivePlay(
          scheme: scheme,
          box: box,
          front: front,
          stunt: stunt,
          blitz: blitz,
          coverage: coverage,
          special: special,
          team_id: teamId,
        );
        myDefense = newDefense;
      } else {
        /*final updatedDefense = DefensiveData(
          id: myDefense!.id,
          createdAt: myDefense!.createdAt,
          scheme: myDefense!.scheme,
          box: myDefense!.box,
          front: front,
          stunt: stunt,
          blitz: blitz,
          coverage: coverage,
          special: special,
          team_id: teamId ?? '',
        );*/
        final result = await defensiveViewModel.updateDefensivePlay(myDefense);
        myDefense = result;
      }
      notifyListeners();
    } catch (e) {
      print('Error creating/updating Defensive Play: $e');
      // Optionally, you could propagate this error to the UI
    }
  }

  // 2.5.2 Deletes Defensive Play
  Future<void> deletePlay(String playId) async {
    try {
      await defensiveViewModel.deleteDefensivePlay(playId); // ✅ Deletes from Supabase
      defense.removeWhere((play) => play?.id == playId); // ✅ Removes from local list
      notifyListeners(); // ✅ Refresh the UI
    } catch (e) {
      print('Error deleting play: $e');
    }
  }

  // 2.6 Dispose Controllers when Done with Functions and Logic
  @override
  void dispose() {
    // Dispose your controllers when done
    schemeController.dispose();
    boxController.dispose();
    frontController.dispose();
    stuntController.dispose();
    blitzController.dispose();
    coverageController.dispose();
    specialController.dispose();
    super.dispose();
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
