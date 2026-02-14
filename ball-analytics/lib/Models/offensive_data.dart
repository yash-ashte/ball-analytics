// offensive_data.dart (FOLDER LOCATION)
// Offensive Data Models: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SERVICES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import '/services/offensive_services.dart';

/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. DEFINE CLASS OF DATA AND MAPPING FROM AND TO JSON (GET SUPABASE NAMES CORRECT) =-=-=-=-=-=-
class OffensiveData {
  // 2.1 DEFINE CLASS OF DATA THAT REPRESENTS DATA TABLES IN SUPABASE
  final String? id;
  final DateTime? createdAt;
   String? personnel;
   String? formation;
   String? adjustment;
   String? shift;
   String? motion;
   String? run;
   String? protection;
   String? pass;
   String? special;
  final String team_id;

  OffensiveData({
    this.id,
    this.createdAt,
    this.personnel,
    this.formation,
    this.adjustment,
    this.shift,
    this.motion,
    this.run,
    this.protection,
    this.pass,
    this.special,
    this.team_id = '',

  });
  // 2.2 MAPPING DATA FROM JSON TO JSON SO DATA IS READABLE BY SUPABASE
    factory OffensiveData.fromJson(Map<String, dynamic> json) {
    return OffensiveData(
      id: json['id']?.toString(),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      personnel: json['personnel']?.toString(),
      formation: json['formation']?.toString(),
      adjustment: json['adjustment']?.toString(),
      shift: json['shift']?.toString(),
      motion: json['motion']?.toString(),
      run: json['run']?.toString(),
      protection: json['protection']?.toString(),
      pass: json['pass']?.toString(),
      special: json['special']?.toString(),
      team_id: json['team_id']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'personnel': personnel,
      'formation': formation,
      'adjustment': adjustment,
      'shift': shift,
      'motion': motion,
      'run': run,
      'protection': protection,
      'pass': pass,
      'special': special,
      'team_id': team_id,
    };
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 3. CREATING MODEL FOR VIEW (RUNS BACKGROUND OPERATIONS OF VIEW) =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
class OffensiveViewModel {
  final OffensiveDataService _offensiveDataService = OffensiveDataService();

  Future<List<OffensiveData?>> getOffensiveData(String team) async {
    try {
      return await _offensiveDataService.getOffensiveData(team);
    } catch (e) {
      print('Error fetching Offensive data model: $e');
      return [];
    }
    //return await _offensiveDataService.getOffensiveData(team);
  }

  Future<OffensiveData> createOffensivePlay({
    String? personnel,
    String? formation,
    String? adjustment,
    String? shift,
    String? motion,
    String? run,
    String? protection,
    String? pass,
    String? special,
    String? team_id,
  }) async {
    final offensiveData = OffensiveData(
      personnel: personnel,
      formation: formation,
      adjustment: adjustment,
      shift: shift,
      motion: motion,
      run: run,
      protection: protection,
      pass: pass,
      special: special,
      team_id: team_id!,
      );
    return await _offensiveDataService.createOffensivePlay(offensiveData);
  }

  Future<OffensiveData> updateOffensivePlay(OffensiveData offensiveData) async {
    return await _offensiveDataService.updateOffensivePlay(offensiveData);
  }

  Future<void> deleteOffensivePlay(String playId) async {
    await _offensiveDataService.deleteOffensivePlay(playId);
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Offensive Data Models: END
