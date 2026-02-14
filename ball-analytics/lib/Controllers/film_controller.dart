import 'package:flutter/material.dart';
import 'package:landingpages/Models/defensive_data.dart';
import 'package:landingpages/Models/offensive_data.dart';
import '/Services/film_services.dart';
import '/Services/team_services.dart';
import '/Models/game_data.dart';

class FilmController extends ChangeNotifier {
  final FilmDataService _filmDataService = FilmDataService();
  final TeamDataService _teamDataService = TeamDataService();

  List<GameData> plays = [];

  String? teamId;
  String? game_id;

  // Basic fields that appear in film.dart
  final TextEditingController playNumberCtrl = TextEditingController(text: '1');
  final TextEditingController driveNumberCtrl = TextEditingController();
  final TextEditingController quarterCtrl = TextEditingController();
  final TextEditingController yardlineCtrl = TextEditingController();
  final TextEditingController hashCtrl = TextEditingController();
  final TextEditingController downCtrl = TextEditingController();
  final TextEditingController distanceCtrl = TextEditingController();

  bool flagValue = false;
  String? selectedResult;

  final TextEditingController personnelCtrl = TextEditingController();
  final TextEditingController formationCtrl = TextEditingController();
  final TextEditingController adjustmentCtrl = TextEditingController();
  final TextEditingController shiftCtrl = TextEditingController();
  final TextEditingController motionCtrl = TextEditingController();
  final TextEditingController runCtrl = TextEditingController();
  final TextEditingController protectionCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();
  final TextEditingController specialOffenseCtrl = TextEditingController();
  bool passCompletedValue = false;

  final TextEditingController schemeCtrl = TextEditingController();
  final TextEditingController boxCtrl = TextEditingController();
  final TextEditingController frontCtrl = TextEditingController();
  final TextEditingController stuntCtrl = TextEditingController();
  final TextEditingController blitzCtrl = TextEditingController();
  final TextEditingController coverageCtrl = TextEditingController();
  final TextEditingController specialDefenseCtrl = TextEditingController();

  // EXTRA fields for yardline toggles
  bool yardlinePlus = true;        // toggles plus vs minus
  int yardlineNumber = 0;          // 0..5, etc.

  // For distance > 15
  final TextEditingController distanceCustomCtrl = TextEditingController();

  // RECENT chips
  List<String> personnelRecent = [];
  List<String> formationRecent = [];
  List<String> adjustmentRecent = [];
  List<String> shiftRecent = [];
  List<String> motionRecent = [];
  List<String> runRecent = [];
  List<String> protectionRecent = [];
  List<String> passRecent = [];
  List<String> specialOffenseRecent = [];

  List<String> schemeRecent = [];
  List<String> boxRecent = [];
  List<String> frontRecent = [];
  List<String> stuntRecent = [];
  List<String> blitzRecent = [];
  List<String> coverageRecent = [];
  List<String> specialDefenseRecent = [];

  // Example add methods:
  void addPersonnel() {
    final val = personnelCtrl.text.trim();
    if (val.isNotEmpty && !personnelRecent.contains(val)) {
      personnelRecent.add(val);
      notifyListeners();
    }
  }

  void addFormation() {
    final val = formationCtrl.text.trim();
    if (val.isNotEmpty && !formationRecent.contains(val)) {
      formationRecent.add(val);
      notifyListeners();
    }
  }

  void addAdjustment() {
    final val = adjustmentCtrl.text.trim();
    if (val.isNotEmpty && !adjustmentRecent.contains(val)) {
      adjustmentRecent.add(val);
      notifyListeners();
    }
  }

  void addShift() {
    final val = shiftCtrl.text.trim();
    if (val.isNotEmpty && !shiftRecent.contains(val)) {
      shiftRecent.add(val);
      notifyListeners();
    }
  }

  void addMotion() {
    final val = motionCtrl.text.trim();
    if (val.isNotEmpty && !motionRecent.contains(val)) {
      motionRecent.add(val);
      notifyListeners();
    }
  }

  void addRun() {
    final val = runCtrl.text.trim();
    if (val.isNotEmpty && !runRecent.contains(val)) {
      runRecent.add(val);
      notifyListeners();
    }
  }

  void addProtection() {
    final val = protectionCtrl.text.trim();
    if (val.isNotEmpty && !protectionRecent.contains(val)) {
      protectionRecent.add(val);
      notifyListeners();
    }
  }

  void addPass() {
    final val = passCtrl.text.trim();
    if (val.isNotEmpty && !passRecent.contains(val)) {
      passRecent.add(val);
      notifyListeners();
    }
  }

  void addSpecialOffense() {
    final val = specialOffenseCtrl.text.trim();
    if (val.isNotEmpty && !specialOffenseRecent.contains(val)) {
      specialOffenseRecent.add(val);
      notifyListeners();
    }
  }

  void addScheme() {
    final val = schemeCtrl.text.trim();
    if (val.isNotEmpty && !schemeRecent.contains(val)) {
      schemeRecent.add(val);
      notifyListeners();
    }
  }

  void addBox() {
    final val = boxCtrl.text.trim();
    if (val.isNotEmpty && !boxRecent.contains(val)) {
      boxRecent.add(val);
      notifyListeners();
    }
  }

  void addFront() {
    final val = frontCtrl.text.trim();
    if (val.isNotEmpty && !frontRecent.contains(val)) {
      frontRecent.add(val);
      notifyListeners();
    }
  }

  void addStunt() {
    final val = stuntCtrl.text.trim();
    if (val.isNotEmpty && !stuntRecent.contains(val)) {
      stuntRecent.add(val);
      notifyListeners();
    }
  }

  void addBlitz() {
    final val = blitzCtrl.text.trim();
    if (val.isNotEmpty && !blitzRecent.contains(val)) {
      blitzRecent.add(val);
      notifyListeners();
    }
  }

  void addCoverage() {
    final val = coverageCtrl.text.trim();
    if (val.isNotEmpty && !coverageRecent.contains(val)) {
      coverageRecent.add(val);
      notifyListeners();
    }
  }

  void addSpecialDefense() {
    final val = specialDefenseCtrl.text.trim();
    if (val.isNotEmpty && !specialDefenseRecent.contains(val)) {
      specialDefenseRecent.add(val);
      notifyListeners();
    }
  }

  // ------------------ INIT / FETCH / SAVE -------------------
  Future<void> initController() async {
    teamId = await _teamDataService.getCurrTeamID();
    if (teamId != null) {
      fetchAllPlays();
    }
    game_id = "4eed9093-3102-4e2c-89f0-2676bddca4a6";
  }

  Future<void> fetchAllPlays() async {
    if (teamId == null) return;
    final result = await _filmDataService.getAllGameData(teamId!);
    plays = result;
    notifyListeners();
  }

  Future<void> savePlay() async {
    if (teamId == null) return;

    // Build the model from the current fields
    final newData = GameData(
      game_id: game_id,
      teamId: teamId!,
      playNumber: int.tryParse(playNumberCtrl.text),
      driveNumber: int.tryParse(driveNumberCtrl.text),
      quarter: int.tryParse(quarterCtrl.text),
      // yardline => plus or minus, plus the yardlineNumber
      yardline: yardlinePlus
          ? yardlineNumber
          : -1 * yardlineNumber,
      hash: hashCtrl.text,
      down: int.tryParse(downCtrl.text),
      distance: int.tryParse(distanceCtrl.text),
      flag: flagValue,
      result: selectedResult,
      offensiveData: OffensiveData(
        personnel: personnelCtrl.text,
        formation: formationCtrl.text,
        adjustment: adjustmentCtrl.text,
        shift: shiftCtrl.text,
        motion: motionCtrl.text,
        run: runCtrl.text,
        protection: protectionCtrl.text,
        pass: passCtrl.text,
        special: specialOffenseCtrl.text,
        
      ), //Offensive Data
      passCompleted: passCompletedValue,
      defensiveData: DefensiveData(
        scheme: schemeCtrl.text,
        box: boxCtrl.text,
        front: frontCtrl.text,
        stunt: stuntCtrl.text,
        blitz: blitzCtrl.text,
        coverage: coverageCtrl.text,
        special: specialDefenseCtrl.text,
      ), //Defensive Data
      // personnel: personnelCtrl.text,
      // formation: formationCtrl.text,
      // adjustment: adjustmentCtrl.text,
      // shift: shiftCtrl.text,
      // motion: motionCtrl.text,
      // run: runCtrl.text,
      // protection: protectionCtrl.text,
      // pass: passCtrl.text,
      // specialOffense: specialOffenseCtrl.text,
      // passCompleted: passCompletedValue,

      // scheme: schemeCtrl.text,
      // box: boxCtrl.text,
      // front: frontCtrl.text,
      // stunt: stuntCtrl.text,
      // blitz: blitzCtrl.text,
      // coverage: coverageCtrl.text,
      // specialDefense: specialDefenseCtrl.text,
    );

    // Insert into supabase
    try {
      final inserted = await _filmDataService.createGameData(newData);
      plays.add(inserted);
      notifyListeners();

      // Optionally auto-increment the play # for next time
      int next = (int.tryParse(playNumberCtrl.text) ?? 0) + 1;
      playNumberCtrl.text = next.toString();

    } catch (e) {
      print('Error saving play: $e');
    }
  }

  @override
  void dispose() {
    playNumberCtrl.dispose();
    driveNumberCtrl.dispose();
    quarterCtrl.dispose();
    yardlineCtrl.dispose();
    hashCtrl.dispose();
    downCtrl.dispose();
    distanceCtrl.dispose();
    distanceCustomCtrl.dispose();

    personnelCtrl.dispose();
    formationCtrl.dispose();
    adjustmentCtrl.dispose();
    shiftCtrl.dispose();
    motionCtrl.dispose();
    runCtrl.dispose();
    protectionCtrl.dispose();
    passCtrl.dispose();
    specialOffenseCtrl.dispose();

    schemeCtrl.dispose();
    boxCtrl.dispose();
    frontCtrl.dispose();
    stuntCtrl.dispose();
    blitzCtrl.dispose();
    coverageCtrl.dispose();
    specialDefenseCtrl.dispose();

    super.dispose();
  }
}
