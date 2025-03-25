import 'package:sabeel/models/locationModel.dart';
import 'package:sabeel/models/partnerModel.dart';

class JobOfferModel {
  String? id;
  PartnerModel? partner;
  String? title;
  String? description;
  String? domain;
  String? type;
  String? targetAudience;
  String? employmentType;
  String? jobOfferType;
  LocationModel? location;
  int? score;
  String? requiredDiploma;
  String? createdAt;

  JobOfferModel(
      {this.description,
      this.title,
      this.id,
      this.location,
      this.type,
      this.domain,
      this.employmentType,
      this.jobOfferType,
      this.partner,
      this.requiredDiploma,
      this.score,
      this.targetAudience,
      this.createdAt});

  factory JobOfferModel.fromJson(Map<String, dynamic> json) {
    return JobOfferModel(
      id: json['id'],
      partner: json['partner'] != null ? PartnerModel.fromJson(json['partner']) : null,
      title: json['title'],
      description: json['description'],
      domain: json['domain'],
      type: json['type'],
      targetAudience: json['targetAudience'],
      employmentType: json['employmentType'],
      jobOfferType: json['jobOfferType'],
      location: json['location'] != null ? LocationModel.fromJson(json['location']) : null,
      score: json['score'],
      requiredDiploma: json['requiredDiploma'],
      createdAt:  json['createdAt']
    );
  }
}
