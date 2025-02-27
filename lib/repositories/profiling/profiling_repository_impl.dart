import 'package:flutter/cupertino.dart';
import 'package:sabeel/data/remote/ApiEndPoints.dart';
import 'package:sabeel/data/remote/network/NetworkApiService.dart';
import 'package:sabeel/repositories/profiling/profiling_repository.dart';

class ProfilingImpl implements ProfilingRepository {

  final NetworkApiService _apiService = NetworkApiService();

  @override
  Future<dynamic> UserTraining(String userid, List<Map<String, dynamic>> trainingData) async {
  final String url = ApiEndPoints.uploadUserTraining(userid);
  try{
    final response = await _apiService.post(
        url,
        trainingData,
        headers: {"Content-Type" :"application/json"}
    );
    return response;
  }
  catch (e) {
    debugPrint("user training Repository Error  : ${e.toString()}");
    rethrow;
  }
  }

  @override
  Future <dynamic> UserConstraints(String userid, List<Map<String, dynamic>> userconstraintData) async {
    final String url = ApiEndPoints.uploadUserConstraints(userid);
    try{
      final response = await _apiService.post(
          url,
          userconstraintData,
          headers: {"Content-Type":"application/json"}
      );
      return response;
    }
    catch(e){
      debugPrint("User Constraint Repository Error:  ${e.toString()} ");
      rethrow;
    }
  }

  @override
  Future <dynamic> Workexperience(String userid, List<Map<String, dynamic>> workexperienceData) async {
    final String url = ApiEndPoints.uploadUserWorkexperience(userid);
    try {
      final response = await _apiService.post(
          url,
          workexperienceData,
          headers: {"Content-Type":"application/json"}
      );
      return response;
    }
    catch (e) {
      debugPrint("Work Experience  Repository Error:  ${e.toString()} ");
      rethrow;
    }
  }

  @override
  Future EducationLevel(String userid, List<Map<String, dynamic>> EducationData) async {
    final String url = ApiEndPoints.uploadEducationLevel(userid);
    try {
      final response = await _apiService.post(
          url,
          EducationData,
          headers: {"Content-Type":"application/json"}
      );
      return response;
    }
    catch (e) {
      debugPrint("Work Experience  Repository Error:  ${e.toString()} ");
      rethrow;
    }
  }


}