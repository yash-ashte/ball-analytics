// team_services.dart
// Team Services: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SUPABASE PACKAGE AND MODEL FILE =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
// 1.1 IMPORT SUPABASE PACKAGE
import 'package:supabase_flutter/supabase_flutter.dart'; // Connects Flutter with Supabase to App
// 1.2 IMPORT MODELS
import '/Models/team_data.dart';                         // Imports Model Team Data to Connect with Supabase
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. CREATE A SERVICE CLASS TO COMMUNICATE WITH SUPABASE AND PERFORM OPERATIONS =-=-=-=-=-=-=-=-
class TeamDataService {
  final SupabaseClient _client = Supabase.instance.client;

  /// Inserts a new team into the `team_data` table.
  Future<TeamData> createTeam(TeamData teamData) async {

    final supabase = Supabase.instance.client;
    final user = supabase.auth.currentUser;

    if (user == null) {
      throw Exception("No user is logged in.");
    }

    final response = await _client
        .from('team_data')
        .insert(teamData.toJson())
        .select()
        .maybeSingle();

    if (response == null) {
      throw Exception("Failed to create team");
    }

    final String teamId = response['id']; // ✅ Get the newly created team's ID

    final updateResponse = await supabase
      .from('profiles')
      .update({'team_id': teamId}) 
      .eq('id', user.id); 

    if (updateResponse == null) {
      throw Exception("Failed to update user profile with team_id.");
    }

    return TeamData.fromJson(response as Map<String, dynamic>);
  }

  /// Retrieves all team rows from the `team_data` table.
  Future<List<TeamData>> getTeamData() async {
    final response = await _client.from('team_data').select();
    final data = response as List<dynamic>;
    return data
        .map((json) => TeamData.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<TeamData>> getTeamDataByID(String id) async {
    final response = await _client.from('team_data').select().eq('id', id);
    final data = response as List<dynamic>;
    return data
        .map((json) => TeamData.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Updates an existing team row in the `team_data` table.
  Future<TeamData> updateTeam(TeamData teamData) async {
    if (teamData.id == null) {
      throw Exception('Team id cannot be null when updating a team.');
    }
    final response = await _client
        .from('team_data')
        .update(teamData.toJson())
        .eq('id', teamData.id!)
        .select()
        .maybeSingle();

    if (response == null) {
      throw Exception("Failed to update team");
    }
    return TeamData.fromJson(response as Map<String, dynamic>);
  }

  /// Deletes a team row from the `team_data` table using its [id].
  Future<void> deleteTeam(int id) async {
    await _client.from('team_data').delete().eq('id', id);
  }

  Future<String?> getCurrTeamID() async {
    final supabase = Supabase.instance.client;
    final user = supabase.auth.currentUser;

    if (user == null) {
      throw Exception("No user is logged in.");
    }
    try {
    final profileResponse = await supabase
        .from('profiles')
        .select('team_id')
        .eq('id', user.id)
        .maybeSingle();
      
    if (profileResponse == null) {
      return null; // Exit if no team is assigned
    }

    if (profileResponse['team_id'] == null){
      print("No team assigned to this user. Skipping team data population.");
      return null;
    }

    return profileResponse['team_id'];
    }
    catch (e) {
      print('Error fetching team id: $e');
      return null;
    }

    
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


// Team Services: END
