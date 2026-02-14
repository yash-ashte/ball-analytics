// game_data.dart
// A model for storing all fields: game data, offensive data, and defensive data,
// in the "game_data" table on Supabase.

import 'package:landingpages/Models/defensive_data.dart';
import 'package:landingpages/Models/offensive_data.dart';

class GameData {
  // Primary key, timestamps
  final String? game_id;
  final DateTime? createdAt;

  // -------- Game Data --------
   int? playNumber;
   int? driveNumber;
   int? quarter;
  // yardline can store the + or - sign, e.g. "+40" or "-30"
   int? yardline;
   String? hash; // L, LM, M, RM, R
   int? down; // 1-4
   int? distance;
   bool? flag;
   String? result; // Touchdown, Sack, Fumble, Interception, First-Down, etc.

  // -------- Offensive Data --------
  OffensiveData? offensiveData;
  DefensiveData? defensiveData;
  //  String? personnel;
  //  String? formation;
  //  String? adjustment;
  //  String? shift;
  //  String? motion;
  //  String? run;
  //  String? protection;
  //  String? pass;
  //  String? specialOffense;
    bool? passCompleted; // pass completed?

  // // -------- Defensive Data --------
  //  String? scheme;
  //  String? box;
  //  String? front;
  //  String? stunt;
  //  String? blitz;
  //  String? coverage;
  //  String? specialDefense;

  // Team Id - so we only see data for the user's team
  final String teamId;

  GameData({
    this.game_id,
    this.createdAt,
    this.playNumber,
    this.driveNumber,
    this.quarter,
    this.yardline,
    this.hash,
    this.down,
    this.distance,
    this.flag,
    this.result,
    this.offensiveData,
    this.passCompleted,
    this.defensiveData,
    this.teamId = '',
  });

  // Convert JSON from Supabase into our GameData object
  factory GameData.fromJson(Map<String, dynamic> json) {
    return GameData(
      game_id: json['id']?.toString(),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      playNumber: json['play_number'],
      driveNumber: json['drive_number'],
      quarter: json['quarter'],
      yardline: json['yardline'],
      hash: json['hash'],
      down: json['down'],
      distance: json['distance'],
      flag: json['flag'],
      result: json['result'],
      offensiveData: OffensiveData.fromJson(json),
      defensiveData: DefensiveData.fromJson(json),
      // personnel: json['personnel'],
      // formation: json['formation'],
      // adjustment: json['adjustment'],
      // shift: json['shift'],
      // motion: json['motion'],
      // run: json['run'],
      // protection: json['protection'],
      // pass: json['pass'],
      // specialOffense: json['special_offense'],
      passCompleted: json['pass_completed'],
      // scheme: json['scheme'],
      // box: json['box'],
      // front: json['front'],
      // stunt: json['stunt'],
      // blitz: json['blitz'],
      // coverage: json['coverage'],
      // specialDefense: json['special_defense'],
      teamId: json['team_id'] ?? '',
    );
  }

  // Convert this object into JSON that Supabase understands
  Map<String, dynamic> toJson() {
    return {
      'play_number': playNumber,
      'drive': driveNumber,
      'quarter': quarter,
      'yardline': yardline,
      'hash': hash,
      'down': down,
      'distance': distance,
      'flag': flag,
      'play_result': result,
      'personnel': offensiveData?.personnel,
      'formation': offensiveData?.formation,
      'adjustment': offensiveData?.adjustment,
      'shift': offensiveData?.shift,
      'motion': offensiveData?.motion,
      'run': offensiveData?.run,
      'protection': offensiveData?.protection,
      'pass': offensiveData?.pass,
      'special_offense': offensiveData?.special,
      // 'formation': formation,
      // 'adjustment': adjustment,
      // 'shift': shift,
      // 'motion': motion,
      // 'run': run,
      // 'protection': protection,
      // 'pass': pass,
      // 'special_offense': specialOffense,
      'pass_completed': passCompleted,
      'scheme': defensiveData?.scheme,
      'box': defensiveData?.box,
      'front': defensiveData?.front,
      'stunt': defensiveData?.stunt,
      'blitz': defensiveData?.blitz,
      'coverage': defensiveData?.coverage,
      'special_defense': defensiveData?.special,
      // 'scheme': scheme,
      // 'box': box,
      // 'front': front,
      // 'stunt': stunt,
      // 'blitz': blitz,
      // 'coverage': coverage,
      // 'special_defense': specialDefense,
      'game_id': game_id,
      'team_id': teamId,
    };
  }
}
