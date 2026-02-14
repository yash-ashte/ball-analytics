
// defensive_services.dart (Services)
// Defensive Services: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SUPABASE PACKAGE AND MODEL FILE =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
// 1.1 IMPORT PACKAGES
import 'package:supabase_flutter/supabase_flutter.dart';
// 1.2 IMPORT MODELS
import '/Models/defensive_data.dart';         // Imports Model Team Data to Connect with Supabase
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. CREATE A SERVICE CLASS TO COMMUNICATE WITH SUPABASE AND PERFORM OPERATIONS =-=-=-=-=-=-=-=-
class DefensiveDataService {
  final SupabaseClient _client = Supabase.instance.client;

  Future<void> addComponent(String component, String data, String team_id) async {
    if (team_id.isEmpty) {
      throw Exception('Team ID cannot be empty.');
    }
    
    if (data.isEmpty) {
      throw Exception('Data cannot be empty.');
    }

    final response = await _client
        .from(component)
        .select()
        .eq(component, data)
        .eq('team_id', team_id)
        .maybeSingle();

    if (response == null) {
      await _client.from(component).insert({'team_id': team_id, component: data});
    }
    else {
      throw Exception('Data already exists.');
    }
  }


  /// Inserts a new play into the `defensive_data` table.
  Future<DefensiveData> createDefensivePlay(DefensiveData defensiveData) async {
    final response = await _client
        .from('defensive_data')
        .insert(defensiveData.toJson())
        .select()
        .maybeSingle();

    if (response == null) {
      throw Exception("Failed to create defensive play");
    }
    else {
      updateDefensiveSubData(defensiveData);
    }
    return DefensiveData.fromJson(response as Map<String, dynamic>);
  }

  /// Retrieves all play rows from the `defensive_data` table.
  Future<List<DefensiveData>> getDefensiveData(String team) async {
    try{
      final response = await _client.from('defensive_data').select().eq('team_id', team);
      final data = response as List<dynamic>;
      //print(data);
      return data
          .map((json) => DefensiveData.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching Defensive data: $e');
      return [];
    }
    /*final response = await _client.from('defensive_data').select().eq('team_id', team);
    final data = response as List<dynamic>;
    return data
        .map((json) => DefensiveData.fromJson(json as Map<String, dynamic>))
        .toList();*/
  }

  /// Updates an existing team row in the `team_data` table.
  Future<DefensiveData> updateDefensivePlay(DefensiveData defensiveData) async {
    if (defensiveData.id == null) {
      throw Exception('Defensive Play id cannot be null when updating a team.');
    }
    final response = await _client
        .from('defensive_data')
        .update(defensiveData.toJson())
        .eq('id', defensiveData.id!)
        .select()
        .maybeSingle();

    if (response == null) {
      throw Exception("Failed to update team");
    } 
    else {
      updateDefensiveSubData(defensiveData);
    }


    return DefensiveData.fromJson(response as Map<String, dynamic>);
  }


  Future<void> updateDefensiveSubData(DefensiveData defensiveData) async {
    if (defensiveData.team_id == null) {
      throw Exception('Defensive Play id cannot be null when updating a team.');
      return;
    }
    final schemeResponse = await Supabase.instance.client
        .from('scheme')
        .select('scheme')
        .eq('scheme', defensiveData.scheme ?? '')
        .eq('team_id', defensiveData.team_id)
        .maybeSingle();

    if (schemeResponse == null) {
      await Supabase.instance.client.from('scheme').insert({'scheme':  defensiveData.scheme ?? '', 'team_id':defensiveData.team_id});
    }

    // Personnel
    final schemeResponses = await Supabase.instance.client
        .from('scheme')
        .select('scheme')
        .eq('scheme', defensiveData.scheme ?? '')
        .maybeSingle();

    if (schemeResponses == null) {
      await Supabase.instance.client.from('personnel').insert({'personnel':  defensiveData.scheme ?? '', 'offensive_play_id': defensiveData.id, 'team_id':defensiveData.team_id});
    }

    //Formation
    final boxResponse = await Supabase.instance.client
        .from('box')
        .select('box')
        .eq('box', defensiveData.box ?? '')
        .eq('team_id', defensiveData.team_id)
        .maybeSingle();
    if (boxResponse == null) {
        await Supabase.instance.client.from('box').insert({
          'box':  defensiveData.box ?? '',
          //'defensive_play_id': defensiveData.id,
          'team_id':defensiveData.team_id});


    }

    //Adjustment
    final adjustmentResponse = await Supabase.instance.client
        .from('front')
        .select('front')
        .eq('front', defensiveData.front ?? '')
        .eq('team_id', defensiveData.team_id)
        .maybeSingle();
    if (adjustmentResponse == null) {
        await Supabase.instance.client.from('front').insert({
          'front':  defensiveData.front ?? '',
          //'defensive_play_id': defensiveData.id,
          'team_id':defensiveData.team_id});

    }

    //Shift
    final stuntResponse = await Supabase.instance.client
        .from('stunt')
        .select('stunt')
        .eq('stunt', defensiveData.stunt ?? '')
        .eq('team_id', defensiveData.team_id)
        .maybeSingle();
    if (stuntResponse == null) {
        await Supabase.instance.client.from('shift').insert({
          'shift':  defensiveData.stunt ?? '',
          //'defensive_play_id': defensiveData.id,
          'team_id':defensiveData.team_id});
    }

    //Motion
    final blitzResponse = await Supabase.instance.client
        .from('blitz')
        .select('blitz')
        .eq('blitz', defensiveData.blitz ?? '')
        .eq('team_id', defensiveData.team_id)
        .maybeSingle();
    if (blitzResponse == null) {
        await Supabase.instance.client.from('blitz').insert({
          'blitz':  defensiveData.blitz ?? '',
          //'defensive_play_id': defensiveData.id,
          'team_id':defensiveData.team_id});
    }

    //Run
    final coverageResponse = await Supabase.instance.client
        .from('coverage')
        .select('coverage')
        .eq('coverage', defensiveData.coverage ?? '')
        .eq('team_id', defensiveData.team_id)
        .maybeSingle();
    if (coverageResponse == null) {
        await Supabase.instance.client.from('coverage').insert({
          'coverage':  defensiveData.coverage ?? '',
          //'defensive_play_id': defensiveData.id,
          'team_id':defensiveData.team_id});
    }

    //Special
    final specialResponse = await Supabase.instance.client
        .from('special_defense')
        .select('special')
        .eq('special', defensiveData.special ?? '')
        .eq('team_id', defensiveData.team_id)
        .maybeSingle();
    if (specialResponse == null) {
        await Supabase.instance.client.from('special_defense').insert({
          'special':  defensiveData.special ?? '',
          // defensive_play_id': defensiveData.id,
          'team_id':defensiveData.team_id});
    }
  }

  /// Deletes a team row from the `team_data` table using its [id].
  Future<void> deleteDefensivePlay(String id) async {
    await _client.from('defensive_data').delete().eq('id', id);
  }
}



/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// +FILE+ Services: END