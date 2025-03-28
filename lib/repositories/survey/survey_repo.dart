import '../../models/surveyModel.dart';
import '../../models/surveyStatusModel.dart';

abstract class SurveyRepo {

  Future<List<SurveyModel>> getAllSurveys();
  Future<int> submitSurvey(String surveyId,Map<String,dynamic> requestBody);
  Future<List<SurveyStatusModel>> getSurveysStatus();
}