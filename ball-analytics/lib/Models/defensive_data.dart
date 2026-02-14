// defensive_data.dart (Models)
// Defensive Data Models: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SERVICES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import '/services/defensive_services.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. DEFINE CLASS OF DATA AND MAPPING FROM AND TO JSON (GET SUPABASE NAMES CORRECT) =-=-=-=-=-=-
class DefensiveData {
  // 2.1 DEFINE CLASS OF DATA THAT REPRESENTS DATA TABLES IN SUPABASE
  final String? id;
  final DateTime? createdAt;
   String? scheme;
   String? box;
   String? front;
   String? stunt;
   String? blitz;
   String? coverage;
   String? special;
  final String team_id;

  DefensiveData({
    this.id,
    this.createdAt,
    this.scheme,
    this.box,
    this.front,
    this.stunt,
    this.blitz,
    this.coverage,
    this.special,
    this.team_id = '',

  });
  // 2.2 MAPPING DATA FROM JSON TO JSON SO DATA IS READABLE BY SUPABASE
    factory DefensiveData.fromJson(Map<String, dynamic> json) {
    return DefensiveData(
      id: json['id']?.toString(),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      scheme: json['scheme']?.toString(),
      box: json['box']?.toString(),
      front: json['front']?.toString(),
      stunt: json['stunt']?.toString(),
      blitz: json['blitz']?.toString(),
      coverage: json['coverage']?.toString(),
      special: json['special']?.toString(),
      team_id: json['team_id']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'scheme': scheme,
      'box': box,
      'front': front,
      'stunt': stunt,
      'blitz': blitz,
      'coverage': coverage,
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
class DefensiveViewModel {
  final DefensiveDataService _defensiveDataService = DefensiveDataService();

  Future<List<DefensiveData?>> getDefensiveData(String team) async {
    try {
      return await _defensiveDataService.getDefensiveData(team);
    } catch (e) {
      print('Error fetching Offensive data model: $e');
      return [];
    }
    //return await _defensiveDataService.getOffensiveData(team);
  }

  Future<DefensiveData> createDefensivePlay({
    String? scheme,
    String? box,
    String? front,
    String? stunt,
    String? blitz,
    String? coverage,
    String? special,
    String? team_id,
  }) async {
    final defensiveData = DefensiveData(
      scheme: scheme,
      box: box,
      front: front,
      stunt: stunt,
      blitz: blitz,
      coverage: coverage,
      special: special,
      team_id: team_id!,
      );
    return await _defensiveDataService.createDefensivePlay(defensiveData);
  }

  Future<DefensiveData> updateDefensivePlay(DefensiveData defensiveData) async {
    return await _defensiveDataService.updateDefensivePlay(defensiveData);
  }

    Future<void> deleteDefensivePlay(String playId) async {
    await _defensiveDataService.deleteDefensivePlay(playId);
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Offensive Data Models: END
