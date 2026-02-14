import 'package:supabase_flutter/supabase_flutter.dart';

class OptionsService {
  final SupabaseClient _client = Supabase.instance.client;

  Future<List<String>> getOptions({
    required String table,
    required String column,
    required String teamId,
  }) async {
    try {
      // Await the query directly; newer versions return data instead of a response object.
      final result = await _client
          .from(table)
          .select(column)
          .eq('team_id', teamId);

      // Ensure the returned result is a List.
      if (result is List) {
        return result.map((item) => item[column].toString()).toList();
      } else {
        throw Exception("Unexpected response format when fetching options from $table.");
      }
    } catch (e) {
      throw Exception("Error fetching $table options: $e");
    }
  }
}
