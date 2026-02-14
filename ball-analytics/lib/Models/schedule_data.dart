// schedule_data.dart (Models)
// Schedule Models: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SERVICES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import '/Services/schedule_services.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. DEFINE CLASS OF DATA AND MAPPING FROM AND TO JSON (GET SUPABASE NAMES CORRECT) =-=-=-=-=-=-
class ScheduleData {
  // 2.1 DEFINE CLASS OF DATA THAT REPRESENTS DATA TABLES IN SUPABASE
  final String? id;
  final DateTime? createdAt;
  final String opponent;
  final DateTime? date;
  final bool? homeOrAway;
  final String? result;
  final String? location;
  final String? logo;

  ScheduleData({
    this.id,
    this.createdAt,
    required this.opponent,
    this.date,
    this.homeOrAway,
    this.result,
    this.location,
    this.logo,
  });
  // 2.2 MAPPING DATA FROM JSON TO JSON SO DATA IS READABLE BY SUPABASE
  factory ScheduleData.fromJson(Map<String, dynamic> json) {
    return ScheduleData(
      id: json['id'] as String?,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      opponent: json['opponent'] as String,
      date: json['date'] != null ? DateTime.parse(json['date']) : null,
      homeOrAway: json['home_or_away'] as bool?,
      result: json['result'] as String?,
      location: json['location'] as String?,
      logo: json['logo'] as String?
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'opponent': opponent,
      'date': date?.toIso8601String(),
      'home_or_away': homeOrAway,
      'result': result,
      'location': location,
      'logo': logo,
    };
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 3. CREATING MODEL FOR VIEW (RUNS BACKGROUND OPERATIONS OF VIEW) =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
class ScheduleViewModel {
  final ScheduleService _scheduleService = ScheduleService();

    // Expose the service via a getter
  ScheduleService get scheduleService => _scheduleService;

  Future<List<ScheduleData>> getSchedules() async {
    return await _scheduleService.getAllSchedules();
  }

  Future<ScheduleData> createSchedule({
    required String opponent,
    DateTime? date,
    bool? homeOrAway,
    String? result,
    String? location,
  }) async {
    final schedule = ScheduleData(
      opponent: opponent,
      date: date,
      homeOrAway: homeOrAway,
      result: result,
      location: location,
    );
    return await _scheduleService.createSchedule(schedule);
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Schedule Models: END
