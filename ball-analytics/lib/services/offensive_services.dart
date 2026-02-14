
// offensive_services.dart (FOLDER LOCATION)
// Offensive Services: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SUPABASE PACKAGE AND MODEL FILE =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
// 1.1 IMPORT PACKAGES
import 'package:supabase_flutter/supabase_flutter.dart';
// 1.2 IMPORT MODELS
import '/Models/offensive_data.dart';         // Imports Model Team Data to Connect with Supabase
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. CREATE A SERVICE CLASS TO COMMUNICATE WITH SUPABASE AND PERFORM OPERATIONS =-=-=-=-=-=-=-=-
class OffensiveDataService {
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



  /// Inserts a new play into the `offensive_data` table.
  Future<OffensiveData> createOffensivePlay(OffensiveData offensiveData) async {
    final response = await _client
        .from('offensive_data')
        .insert(offensiveData.toJson())
        .select()
        .maybeSingle();

    if (response == null) {
      throw Exception("Failed to create offensive play");
    }
    else {
      updateOffensiveSubData(offensiveData);
    }
    return OffensiveData.fromJson(response as Map<String, dynamic>);
  }

  /// Retrieves all play rows from the `offensive_data` table.
  Future<List<OffensiveData>> getOffensiveData(String team) async {
    try{
      final response = await _client.from('offensive_data').select().eq('team_id', team);
      final data = response as List<dynamic>;
      //print(data);
      return data
          .map((json) => OffensiveData.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching Offensive data: $e');
      return [];
    }
    /*final response = await _client.from('offensive_data').select().eq('team_id', team);
    final data = response as List<dynamic>;
    return data
        .map((json) => OffensiveData.fromJson(json as Map<String, dynamic>))
        .toList();*/
  }

  /// Updates an existing team row in the `team_data` table.
  Future<OffensiveData> updateOffensivePlay(OffensiveData offensiveData) async {
    if (offensiveData.id == null) {
      throw Exception('Offensive Play id cannot be null when updating a team.');
    }
    final response = await _client
        .from('offensive_data')
        .update(offensiveData.toJson())
        .eq('id', offensiveData.id!)
        .select()
        .maybeSingle();

    if (response == null) {
      throw Exception("Failed to update team");
    } 
    else {
      updateOffensiveSubData(offensiveData);
    }


    return OffensiveData.fromJson(response as Map<String, dynamic>);
  }

   Future<void> updateOffensiveSubData(OffensiveData offensiveData) async {
    if (offensiveData.team_id == null) {
      throw Exception('Offensive Play id cannot be null when updating a team.');
      return;
    }
    final personnelResponse = await Supabase.instance.client
        .from('personnel')
        .select('personnel')
        .eq('personnel', offensiveData.personnel ?? '')
        .eq('team_id', offensiveData.team_id)
        .maybeSingle();

    if (personnelResponse == null) {
      await Supabase.instance.client.from('personnel').insert({'personnel':  offensiveData.personnel ?? '', 'team_id':offensiveData.team_id});
    }

    // Personnel
    /*final personnelResponses = await Supabase.instance.client
        .from('personnel')
        .select('personnel')
        .eq('personnel', offensiveData.personnel ?? '')
        .maybeSingle();

    if (personnelResponses == null) {
      await Supabase.instance.client.from('personnel').insert({'personnel':  offensiveData.personnel ?? '', 'offensive_play_id': offensiveData.id, 'team_id':offensiveData.team_id});
    }*/

    //Formation
    final formationResponse = await Supabase.instance.client
        .from('formation')
        .select('formation')
        .eq('formation', offensiveData.formation ?? '')
        .eq('team_id', offensiveData.team_id)
        .maybeSingle();
    if (formationResponse == null) {
        await Supabase.instance.client.from('formation').insert({
          'formation':  offensiveData.formation ?? '',
          //'type': offensiveData.formation ?? '', //CHANGE
          //'strength': offensiveData.formation ?? '', //CHANGE
          //'offensive_play_id': offensiveData.id,
          'team_id':offensiveData.team_id});


    }

    //Adjustment
    final adjustmentResponse = await Supabase.instance.client
        .from('adjustment')
        .select('adjustment')
        .eq('adjustment', offensiveData.adjustment ?? '')
        .eq('team_id', offensiveData.team_id)
        .maybeSingle();
    if (adjustmentResponse == null) {
        await Supabase.instance.client.from('adjustment').insert({
          'adjustment':  offensiveData.adjustment ?? '',
          //'offensive_play_id': offensiveData.id,
          'team_id':offensiveData.team_id});

    }

    //Shift
    final shiftResponse = await Supabase.instance.client
        .from('shift')
        .select('shift')
        .eq('shift', offensiveData.shift ?? '')
        .eq('team_id', offensiveData.team_id)
        .maybeSingle();
    if (shiftResponse == null) {
        await Supabase.instance.client.from('shift').insert({
          'shift':  offensiveData.shift ?? '',
          //'offensive_play_id': offensiveData.id,
          'team_id':offensiveData.team_id});
    }

    //Motion
    final motionResponse = await Supabase.instance.client
        .from('motion')
        .select('motion')
        .eq('motion', offensiveData.motion ?? '')
        .eq('team_id', offensiveData.team_id)
        .maybeSingle();
    if (motionResponse == null) {
        await Supabase.instance.client.from('motion').insert({
          'motion':  offensiveData.motion ?? '',
          //'offensive_play_id': offensiveData.id,
          'team_id':offensiveData.team_id});
    }

    //Run
    final runResponse = await Supabase.instance.client
        .from('run')
        .select('run')
        .eq('run', offensiveData.run ?? '')
        .eq('team_id', offensiveData.team_id)
        .maybeSingle();
    if (runResponse == null) {
        await Supabase.instance.client.from('run').insert({
          'run':  offensiveData.run ?? '',
          //'offensive_play_id': offensiveData.id,
          'team_id':offensiveData.team_id});
    }

    //protection
    final protectionResponse = await Supabase.instance.client
        .from('protection')
        .select('protection')
        .eq('protection', offensiveData.protection ?? '')
        .eq('team_id', offensiveData.team_id)
        .maybeSingle();
    if (protectionResponse == null) {
        await Supabase.instance.client.from('protection').insert({
          'protection':  offensiveData.protection ?? '',
          //'offensive_play_id': offensiveData.id,
          'team_id':offensiveData.team_id});
    }

    final passResponse = await Supabase.instance.client
        .from('pass')
        .select('pass')
        .eq('pass', offensiveData.pass ?? '')
        .eq('team_id', offensiveData.team_id)
        .maybeSingle();
    if (protectionResponse == null) {
        await Supabase.instance.client.from('pass').insert({
          'pass':  offensiveData.protection ?? '',
          //'type': offensiveData.formation ?? '', //CHANGE
          //'direction': offensiveData.formation ?? '', //CHANGE
          //'offensive_play_id': offensiveData.id,
          'team_id':offensiveData.team_id});
    }

    //Special
    final specialResponse = await Supabase.instance.client
        .from('special_offense')
        .select('special')
        .eq('special', offensiveData.special ?? '')
        .eq('team_id', offensiveData.team_id)
        .maybeSingle();
    if (specialResponse == null) {
        await Supabase.instance.client.from('special_offense').insert({
          'special':  offensiveData.special ?? '',
          //'offensive_play_id': offensiveData.id,
          'team_id':offensiveData.team_id});
    }
  }

  /// Deletes a team row from the `team_data` table using its [id].
  Future<void> deleteOffensivePlay(String id) async {
    await _client.from('offensive_data').delete().eq('id', id);
  }
}



/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// +FILE+ Services: END
