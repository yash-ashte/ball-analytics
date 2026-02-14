// opponent_services.dart
// Opponent Services: START


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SUPABASE PACKAGE AND MODEL FILE =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
// 1.1 IMPORT SUPABASE PACKAGE
import 'package:supabase_flutter/supabase_flutter.dart';
// 1.2 IMPORT MODELS
import '/Models/opponent_data.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. CREATE A SERVICE CLASS TO COMMUNICATE WITH SUPABASE AND PERFORM OPERATIONS =-=-=-=-=-=-=-=-
class OpponentService {
  final SupabaseClient _client = Supabase.instance.client;

  /// Inserts a new opponent into the `opponent_data` table.
  Future<OpponentData> createOpponent(OpponentData data) async {
    final supabase = Supabase.instance.client;
    final user = supabase.auth.currentUser;

    if (user == null) {
      throw Exception('User must be authenticated to create an opponent.');
    }

    final profileResponse = await supabase
      .from('profiles')
      .select('team_id')
      .eq('id', user.id)
      .maybeSingle();

    if (profileResponse == null || profileResponse['team_id'] == null) {
      throw Exception("No team assigned to this user.");
    }

    final String teamId = profileResponse['team_id'];

    final response = await _client
        .from('opponent_data')
        .insert({
        'logo': data.logo,
        'name': data.name,
        'year': data.year,
        'team_id': teamId,
        })
        .select()
        .maybeSingle();

    if (response == null) {
      throw Exception("Failed to create opponent");
    }
    return OpponentData.fromJson(response as Map<String, dynamic>);
  }

  /// Retrieves all opponents from the `opponent_data` table.
  Future<List<OpponentData>> getOpponentData() async {
    final response = await _client.from('opponent_data').select();
    final data = response as List<dynamic>;
    return data
        .map((json) => OpponentData.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Updates an existing opponent row in the `opponent_data` table.
  Future<OpponentData> updateOpponent(OpponentData data) async {
    if (data.id == null) {
      throw Exception('Opponent id cannot be null when updating an opponent.');
    }
    final response = await _client
        .from('opponent_data')
        .update(data.toJson())
        .eq('id', data.id!)
        .select()
        .maybeSingle();

    if (response == null) {
      throw Exception("Failed to update opponent");
    }
    return OpponentData.fromJson(response as Map<String, dynamic>);
  }

  /// Deletes an opponent row from the `opponent_data` table using its [id].
  Future<void> deleteOpponent(int id) async {
    await _client.from('opponent_data').delete().eq('id', id);
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


// Opponent Services: END