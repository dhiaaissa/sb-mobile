import '../../models/surveyModel.dart';

abstract class SurveyRepo {

  Future<List<SurveyModel>> getAllSurveys();
  Future<int> submitSurvey(String surveyId,Map<String,dynamic> requestBody);
}