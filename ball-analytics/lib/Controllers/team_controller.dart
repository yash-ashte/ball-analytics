// team_controller.dart (FOLDER LOCATION)
// Team Controllers: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT PACKAGES AND MODELS =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
// 1.1 IMPORT PACKAGES
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart'; 
// 1.2 IMPORT MODELS
import '/Models/opponent_data.dart';
import '/Models/schedule_data.dart';
import '/Models/team_data.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. CONTROLS LOGIC AND FUNCTIONS BEHIND DATA MODELS AND USER INTERFACE =-=-=-=-=-=-=-=-=-=-=-=-
// 2.1 Define Controller Class and Define Variables
class MyTeamController extends ChangeNotifier {
  // TextEditingControllers for team info
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController teamNameController = TextEditingController();
  final TextEditingController teamLocationController = TextEditingController();
  final TextEditingController teamYearController = TextEditingController();
  final TextEditingController teamLogoController = TextEditingController();

// 2.2 Add Local State Variables (IMPORTED FROM DATA MODELS)
  TeamData? myTeam;
  List<OpponentData> opponents = [];
  List<ScheduleData> schedules = [];
  String? teamId = "";
  List<TeamData> teamResponse = <TeamData>[];



// 2.3 Create View Model Instances
  final MyTeamViewModel teamViewModel = MyTeamViewModel();
  final OpponentViewModel opponentViewModel = OpponentViewModel();
  final ScheduleViewModel scheduleViewModel = ScheduleViewModel();

 

// 2.4 FUNCTIONS: Fetch Data from SUPABASE (SUPABASE->SERVICES->MODELS->CONTROLLERS->UI)
  // 2.4.1 Fetches Team Data
  Future<void> fetchTeamData() async {
      teamId = await teamViewModel.getTeamID();

      if (teamId != null) {
        teamResponse = await teamViewModel.getTeamDataByID(teamId ?? '');
      }
      

      if (teamResponse != null) {
        myTeam = teamResponse.first;
        teamNameController.text = myTeam!.name;
        teamLocationController.text = myTeam!.location;
        teamYearController.text = myTeam!.year ?? '';
        teamLogoController.text = myTeam!.logo ?? '';

        await fetchOpponents();
        await fetchSchedules();
        notifyListeners();
      }
  }

  // 2.4.2 Fetches Opponent List
  Future<void> fetchOpponents(/*String teamId*/) async {
    try {
      final response = await Supabase.instance.client
        .from('opponent_data')
        .select()
        .eq('team_id', teamId ?? '');
      opponents = response.map((json) => OpponentData.fromJson(json as Map<String, dynamic>)).toList();
      notifyListeners();
      /*opponents = await opponentViewModel.getOpponents();
      notifyListeners();*/
    } catch (e) {
      print('Error fetching opponents: $e');
    }
  }

  // 2.4.3 Fetches Schedule List
  Future<void> fetchSchedules(/*String teamId*/) async {
    try {
      //schedules = await scheduleViewModel.getSchedules();
      //notifyListeners();
      final response = await Supabase.instance.client
        .from('schedule_data')
        .select()
        .eq('team_id', teamId ?? ''); // ✅ Fetch only schedules for this team

    schedules = response.map((json) => ScheduleData.fromJson(json as Map<String, dynamic>)).toList();
    notifyListeners();
    } catch (e) {
      print('Error fetching schedules: $e');
    }
  }

// 2.5 FUNCTIONS Creates or Updates to SUPABASE (UI->CONTROLLERS->MODELS->SERVICES->SUPABASE)
  // 2.5.1 Sends Team Data
  Future<void> createOrUpdateTeam() async {
    final name = teamNameController.text.trim();
    final location = teamLocationController.text.trim();
    final year = teamYearController.text.trim();
    final logo = teamLogoController.text.trim();

    try {
      if (myTeam == null) {
        final newTeam = await teamViewModel.createTeam(
          name: name,
          location: location,
          year: year,
          logo: logo,
        );
        myTeam = newTeam;
      } else {
        final updatedTeam = TeamData(
          id: myTeam!.id,
          createdAt: myTeam!.createdAt,
          name: name,
          location: location,
          year: year,
          logo: logo,
        );
        final result = await teamViewModel.updateTeam(updatedTeam);
        myTeam = result;
      }
      notifyListeners();
    } catch (e) {
      print('Error creating/updating team: $e');
      // Optionally, you could propagate this error to the UI
    }
  }

// 2.6 Dispose Controllers when Done with Functions and Logic
  @override
  void dispose() {
    // Dispose your controllers when done
    teamNameController.dispose();
    teamLocationController.dispose();
    teamYearController.dispose();
    teamLogoController.dispose();
    super.dispose();
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Team Controllers: END