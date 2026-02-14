// film_services.dart
// Provides methods to create/read data in the "game_data" table.

import 'package:supabase_flutter/supabase_flutter.dart';
import '/Models/game_data.dart';

class FilmDataService {
  final SupabaseClient _client = Supabase.instance.client;

  // Insert a new play into "game_data" table.
  Future<GameData> createGameData(GameData data) async {
    print(data.toJson());
    final response = await _client
        .from('game_data')
        .insert(data.toJson())
        .select()
        .maybeSingle();
    
    if (response == null) {
      throw Exception('Failed to insert play into game_data table.');
    }

    return GameData.fromJson(response as Map<String, dynamic>);
  }

  // Fetch all plays from the "game_data" table for this team_id.
  Future<List<GameData>> getAllGameData(String game_id) async {
    try {
      final response = await _client
          .from('game_data')
          .select()
          .eq('game_id', game_id)
          .order('created_at', ascending: false);

      if (response is List) {
        return response
            .map((item) => GameData.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      print('Error fetching game_data: $e');
      return [];
    }
  }

  // (Optional) If you want to allow editing a saved play
  Future<GameData> updateGameData(GameData data) async {
    if (data.game_id == null) {
      throw Exception('No ID found. Cannot update a record without an ID.');
    }
    final response = await _client
        .from('game_data')
        .update(data.toJson())
        .eq('id', data.game_id as Object)
        .select()
        .maybeSingle();

    if (response == null) {
      throw Exception('Failed to update game_data row.');
    }
    return GameData.fromJson(response as Map<String, dynamic>);
  }

  // (Optional) If you want to allow deletion
  Future<void> deleteGameData(String id) async {
    await _client.from('game_data').delete().eq('id', id);
  }
}
