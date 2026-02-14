// team_data.dart (FOLDER LOCATION)
// Team Data Models: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SERVICES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
import '../services/team_services.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. DEFINE CLASS OF DATA AND MAPPING FROM AND TO JSON (GET SUPABASE NAMES CORRECT) =-=-=-=-=-=-
class TeamData {
  // 2.1 DEFINE CLASS OF DATA THAT REPRESENTS DATA TABLES IN SUPABASE
  final String? id;
  final DateTime? createdAt;
  final String name;
  final String location;
  final String? logo;
  final String? year;

  TeamData({
    this.id,
    this.createdAt,
    required this.name,
    required this.location,
    this.logo,
    this.year,
  });
  // 2.2 MAPPING DATA FROM JSON TO JSON SO DATA IS READBALE BY SUPABASE
  factory TeamData.fromJson(Map<String, dynamic> json) {
    return TeamData(
      id: json['id'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      name: json['name'] as String,
      location: json['location'] as String,
      logo: json['logo'] as String?,
      year: json['year'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'location': location,
      'logo': logo,
      'year': year,
    };
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 3. CREATING MODEL FOR VIEW (RUNS BACKGROUND OPERATIONS OF VIEW) =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
class MyTeamViewModel {
  final TeamDataService _teamDataService = TeamDataService();

  Future<TeamData?> getTeam() async {
    final teams = await _teamDataService.getTeamData();
    if (teams.isNotEmpty) {
      return teams.first;
    }
    return null;
  }

  Future<String?> getTeamID() async {
    return await _teamDataService.getCurrTeamID(); 
  }

  Future<List<TeamData>> getTeamDataByID(String id) async {
    return await _teamDataService.getTeamDataByID(id); 
  }





  Future<TeamData> createTeam({
    required String name,
    required String location,
    String? logo,
    String? year,
  }) async {
    final teamData = TeamData(name: name, location: location, logo: logo, year: year);
    return await _teamDataService.createTeam(teamData);
  }

  Future<TeamData> updateTeam(TeamData teamData) async {
    return await _teamDataService.updateTeam(teamData);
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// +FILE+ Models: END