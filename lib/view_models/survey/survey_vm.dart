import 'package:flutter/cupertino.dart';
import 'package:sabeel/models/surveyModel.dart';
import 'package:sabeel/repositories/survey/survey_repo.dart';

import '../../data/remote/ApiResponse.dart';

class SurveyVM extends ChangeNotifier {
  late SurveyRepo surveyRepo;

  SurveyVM({required this.surveyRepo});

  ApiResponse<List<SurveyModel>> surveyListResponse = ApiResponse.loading();

  void _setSurveyList(ApiResponse<List<SurveyModel>> response) {
    debugPrint("survey list response : ${response.status}");
    surveyListResponse = response;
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
