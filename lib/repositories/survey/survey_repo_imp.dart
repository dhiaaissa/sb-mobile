import 'package:sabeel/models/surveyModel.dart';
import 'package:sabeel/models/surveyStatusModel.dart';
import 'package:sabeel/repositories/survey/survey_repo.dart';

import '../../data/remote/ApiEndPoints.dart';
import '../../data/remote/network/BaseApiService.dart';
import '../../data/remote/network/NetworkApiService.dart';

class SurveyRepoIMP implements SurveyRepo {

  final BaseApiService _apiService = NetworkApiService();
  final ApiEndPoints _apiEndPoints = ApiEndPoints();


  @override
  Future<List<SurveyModel>> getAllSurveys() async {
    final String url = ApiEndPoints.getAllSurveys();
    try {
      final response = await _apiService.get(url);
      print("Response: $response");

      // Parse the list of surveys
      List<dynamic> surveyList = response; // Ensure this is a List
      List<SurveyModel> surveys = surveyList
          .map((surveyJson) => SurveyModel.fromJson(surveyJson as Map<String, dynamic>))
          .toList();

      return surveys;
    } catch (e) {
      print("error $e");
      rethrow;
    }
  }

  @override
  Future<int> submitSurvey(String surveyId,Map<String,dynamic> requestBody) async {
    final String url = ApiEndPoints.answerSurvey(surveyId);
    try {
      final response = await _apiService.post(url,requestBody);

      print("response status code ${response.statusCode}");

      return response.statusCode;
    }catch(e){
      print(e);
      return 500;
    }
  }

  @override
  Future<List<SurveyStatusModel>> getSurveysStatus() async {
    final String url = ApiEndPoints.getSurveyStatus();
    try {
      final response = await _apiService.get(url);
      print("Response: $response");

      // Parse the list of surveys
      List<dynamic> surveyList = response; // Ensure this is a List
      List<SurveyStatusModel> surveys = surveyList
          .map((surveyJson) => SurveyStatusModel.fromJson(surveyJson as Map<String, dynamic>))
          .toList();
      return surveys;
  } catch (e) {
      print("error $e");
      rethrow;
    }
  }

}
