// schedule_services.dart
// Schedule Services: START


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SUPABASE PACKAGE AND MODEL FILE =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
// 1.1 IMPORT SUPABASE PACKAGE
import 'package:supabase_flutter/supabase_flutter.dart';
// 1.2 IMPORT MODELS
import '/Models/schedule_data.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. CREATE A SERVICE CLASS TO COMMUNICATE WITH SUPABASE AND PERFORM OPERATIONS =-=-=-=-=-=-=-=-
class ScheduleService {
  final SupabaseClient _client = Supabase.instance.client;

  /// Inserts a new schedule entry into the `schedule_data` table.
  Future<ScheduleData> createSchedule(ScheduleData data) async {
    final response = await _client
        .from('schedule_data')
        .insert(data.toJson())
        .select()
        .maybeSingle();

    if (response == null) {
      throw Exception("Failed to create schedule");
    }
    return ScheduleData.fromJson(response as Map<String, dynamic>);
  }

  /// Retrieves all schedule rows from the `schedule_data` table.
  Future<List<ScheduleData>> getAllSchedules() async {
    final response = await _client.from('schedule_data').select();
    final data = response as List<dynamic>;
    return data
        .map((json) => ScheduleData.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Updates an existing schedule row in the `schedule_data` table.
  Future<ScheduleData> updateSchedule(ScheduleData data) async {
    if (data.id == null) {
      throw Exception('Schedule id cannot be null when updating a schedule.');
    }
    final response = await _client
        .from('schedule_data')
        .update(data.toJson())
        .eq('id', data.id!)
        .select()
        .maybeSingle();

    if (response == null) {
      throw Exception("Failed to update schedule");
    }
    return ScheduleData.fromJson(response as Map<String, dynamic>);
  }

  /// Deletes a schedule row from the `schedule_data` table using its [id].
  Future<void> deleteSchedule(int id) async {
    await _client.from('schedule_data').delete().eq('id', id);
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


// Schedule Services: END