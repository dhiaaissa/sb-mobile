import 'package:flutter/cupertino.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/ApiEndPoints.dart';
import 'package:sabeel/data/remote/network/NetworkApiService.dart';
import 'package:sabeel/repositories/profiling_repo/profiling_repository.dart';

class ProfilingImpl implements ProfilingRepository {

  final NetworkApiService _apiService = NetworkApiService();

  @override
  Future<dynamic> UserTraining(String userid, Map<String, dynamic> trainingData) async {
  final String url = ApiEndPoints.uploadUserTraining(userid);
  final token = await GlobalPreferences().getToken();

  try{
    final response = await _apiService.put(
        url,
        trainingData,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );
    return response;
  }
  catch (e) {
    debugPrint("user training Repository Error  : ${e.toString()}");
    rethrow;
  }
  }

  @override
  Future <dynamic> UserConstraints(String userid, Map<String, dynamic> userconstraintData) async {
    final String url = ApiEndPoints.uploadUserConstraints(userid);
    final token = await GlobalPreferences().getToken();

    try{
      final response = await _apiService.put(
          url,
          userconstraintData,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      return response;
    }
    catch(e){
      debugPrint("User Constraint Repository Error:  ${e.toString()} ");
      rethrow;
    }
  }

  @override
  Future <dynamic> Workexperience(String userid, Map<String, dynamic> workexperienceData) async {
    final String url = ApiEndPoints.uploadUserWorkexperience(userid);
    final token = await GlobalPreferences().getToken();

    try {
      final response = await _apiService.put(
          url,
          workexperienceData,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },

      );
      return response;
    }
    catch (e) {
      debugPrint("Work Experience  Repository Error:  ${e.toString()} ");
      rethrow;
    }
  }
  @override
  Future <dynamic> EducationLevel(String userid, Map<String, dynamic> EducationData) async {
    final String url = ApiEndPoints.uploadEducationLevel(userid);
    final token = await GlobalPreferences().getToken();
    try {
      final response = await _apiService.put(
          url,
          EducationData,
          headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },

      );
      return response;
    }
    catch (e) {
      debugPrint("Work Experience  Repository Error:  ${e.toString()} ");
      rethrow;
    }
  }

  @override
  Future<dynamic> GetEducationLevel(String userid) async {
    final String url = ApiEndPoints.getEducationLevel(userid);
    final token = await GlobalPreferences().getToken();
    debugPrint("Token used for Education update: $token");
    try {
      final response = await _apiService.get(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },

      );
      debugPrint("Token used for Education response: $response");

      return response;

    } catch (e) {
      debugPrint("Get Education Repository Error: ${e.toString()}");
      rethrow;
    }
  }


  @override
  Future <dynamic> GetUserConstraints(String userid) async {
    final String url = ApiEndPoints.getUserConstraints(userid);
    final token = await GlobalPreferences().getToken();

    try{
      final response = await _apiService.get(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },

      );
      return response;
    }
    catch(e){
      debugPrint("Get User Contraint Repository Error: ${e.toString()}");
      rethrow;
    }
  }

  @override
  Future <dynamic> GetUserTraining(String userid) async {
    final String url = ApiEndPoints.getUserTraining(userid);
    final token = await GlobalPreferences().getToken();

    try{
      final response = await _apiService.get(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },

      );
      return response;
    }
    catch(e){
      debugPrint("Get Education Repository Error: ${e.toString()}");
      rethrow;
    }
  }
  @override
  Future <dynamic> GetWorkexperience(String userid) async {
   final String url = ApiEndPoints.getUserWorkexperience(userid);
   final token = await GlobalPreferences().getToken();

   try{
     final response = await _apiService.get(
       url,
       headers: {
         "Content-Type": "application/json",
         "Authorization": "Bearer $token",
       },

     );

     return response;
   }
   catch(e){
     rethrow;
   }
  }


}