import 'package:sabeel/models/surveyModel.dart';

class SurveyStatusModel {
  String? status;
  SurveyModel? survey;

  SurveyStatusModel({this.status,this.survey});



  factory SurveyStatusModel.fromJson(Map<String, dynamic>? json) {
    return SurveyStatusModel(
      status: json?['status'] ?? null,
      survey: json?['survey'] != null ? SurveyModel.fromJson(json?['survey']) : null,
    );
  }

}