import 'package:sabeel/models/partnerModel.dart';

import '../locationModel.dart';


class TrainingModel {
  String? id;
  PartnerModel? partner;
  String? title;
  String? description;
  String? domain;
  String? type;
  String? targetAudience;
  String? employmentType;
  String? startDate;
  int? durationInDays;
  String? cost;
  LocationModel? location;
  int? score;
  String? villageName;
  String? requirement;

  TrainingModel(
      {this.id,
      this.location,
      this.targetAudience,
      this.score,
      this.partner,
      this.employmentType,
      this.domain,
      this.type,
      this.title,
      this.description,
      this.startDate,
      this.cost,
      this.durationInDays,
      this.requirement,
      this.villageName});


  factory TrainingModel.fromJson(Map<String, dynamic>? json) {
    return TrainingModel(
      id: json?['id'] ?? null,
      partner: json?['partner'] != null ? PartnerModel.fromJson(json!['partner']) : null,
      title: json?['title'] ?? null,
      description: json?['description'] ?? null,
      domain: json?['domain'] ?? null,
      type: json?['type'] ?? null,
      targetAudience: json?['targetAudience'] ?? null,
      employmentType: json?['employmentType'] ?? null,
      startDate: json?['startDate'] ?? null,
      durationInDays: json!['durationInDays'] != null ? json['durationInDays'] as int : null,
      cost: json['cost'] ?? null,
      location: json['location'] != null ? LocationModel.fromJson(json['location']) : null,
      score: json['score'] != null ? json['score'] as int : null,
      villageName: json['villageName'] ?? null,
      requirement: json['requirement'] ?? null,
    );
  }
}
