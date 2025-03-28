import 'package:flutter/cupertino.dart';
import 'package:sabeel/models/surveyModel.dart';
import 'package:sabeel/models/surveyStatusModel.dart';
import 'package:sabeel/repositories/survey/survey_repo.dart';

import '../../data/remote/ApiResponse.dart';

class SurveyVM extends ChangeNotifier {
  late SurveyRepo surveyRepo;

  SurveyVM({required this.surveyRepo});

  ApiResponse<List<SurveyModel>> surveyListResponse = ApiResponse.loading();
  ApiResponse<List<SurveyStatusModel>> surveyStatusListResponse = ApiResponse.loading();

  void _setSurveyList(ApiResponse<List<SurveyModel>> response) {
    debugPrint("survey list response : ${response.status}");
    surveyListResponse = response;
    notifyListeners();
  }
  void _setSurveyStatusList(ApiResponse<List<SurveyStatusModel>> response) {
    debugPrint("survey status list response : ${response.status}");
    surveyStatusListResponse = response;
    notifyListeners();
  }

  Future<List<SurveyModel>> getAllSurveys() async {
    try {
      List<SurveyModel> surveyList = await surveyRepo.getAllSurveys();
      _setSurveyList(ApiResponse.completed(surveyList));
      notifyListeners();
      return surveyList;
    } catch (e) {
      _setSurveyList(ApiResponse.error(e.toString()));
      notifyListeners();
      return [];
    }
  }
  Future<List<SurveyStatusModel>> getAllSurveyStatus() async {
    try {
      List<SurveyStatusModel> surveyList = await surveyRepo.getSurveysStatus();
      _setSurveyStatusList(ApiResponse.completed(surveyList));
      notifyListeners();
      return surveyList;
    } catch (e) {
      _setSurveyStatusList(ApiResponse.error(e.toString()));
      notifyListeners();
      return [];
    }
  }

  Future<int> submitSurvey(
      String surveyId, Map<String, dynamic> requestBody) async {
    try {
      int statusCode = await surveyRepo.submitSurvey(surveyId, requestBody);
      return statusCode;
    } catch (e) {
      print(e);
      return 500;
    }
  }
}
