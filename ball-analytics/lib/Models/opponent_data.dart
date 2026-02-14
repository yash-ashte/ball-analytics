// opponent_data.dart (Models)
// Opponents Models: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SERVICES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import '/Services/opponent_services.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. DEFINE CLASS OF DATA AND MAPPING FROM AND TO JSON (GET SUPABASE NAMES CORRECT) =-=-=-=-=-=-
class OpponentData {
  // 2.1 DEFINE CLASS OF DATA THAT REPRESENTS DATA TABLES IN SUPABASE
  final String? id;
  final DateTime? createdAt;
  final String name;
  final String? year;
  final  String? team_id;
  final String? logo;

  OpponentData({
    this.id,
    this.createdAt,
    required this.name,
    this.year,
    this.team_id,
    this.logo,
  });
  // 2.2 MAPPING DATA FROM JSON TO JSON SO DATA IS READABLE BY SUPABASE
  factory OpponentData.fromJson(Map<String, dynamic> json) {
    return OpponentData(
      id: json['id'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      name: json['name'] as String,
      year: json['year'] as String?,
      team_id: json['team_id'] as String,
      logo: json['logo'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'year': year,
      'team_id': team_id,
      'logo': logo,
    };
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 3. CREATING MODEL FOR VIEW (RUNS BACKGROUND OPERATIONS OF VIEW) =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
class OpponentViewModel {
  final OpponentService _opponentService = OpponentService();

    // Expose the service via a getter
  OpponentService get opponentService => _opponentService;

  Future<List<OpponentData>> getOpponents() async {
    return await _opponentService.getOpponentData();
  }

  Future<OpponentData> createOpponent({
    required String name,
    String? year,
    String? logo,
  }) async {
    final opponent = OpponentData(name: name, year: year, logo: logo,);
    return await _opponentService.createOpponent(opponent);
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Opponent Models: END
