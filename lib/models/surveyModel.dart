import 'package:sabeel/models/questionModel.dart';

class SurveyModel {

  String? id;
  String? title;
  String? description;
  String? category;
  List<QuestionModel>? questions;

  SurveyModel({
    this.id,
    this.title,
    this.description,
    this.category,
    this.questions,
  });

  factory SurveyModel.fromJson(Map<String, dynamic>? json) {
    return SurveyModel(
      id: json?['id'] ?? null,
      title: json?['title'] ?? null,
      description: json?['description'] ?? null,
      category: json?['category'] ?? null,
      questions: json?['questions'] != null
          ? (json?['questions'] as List<dynamic>) // Ensure it's a List<dynamic>
          .map((e) => QuestionModel.fromJson(e as Map<String, dynamic>)) // cast each element as Map<String, dynamic>
          .toList()
          : null,
    );
  }
}
