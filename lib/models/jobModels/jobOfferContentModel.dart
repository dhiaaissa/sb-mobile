import 'JobOfferModel.dart';

class JobOfferContentModel {
  JobOfferModel jobOffer;
  double? distanceInKm;
  bool? isExactMatch;
  double? matchingScore;
  List<String>? matchingCriteria;
  List<String>? missingUserData;
  double? estimatedTravelTimeByCarInMinutes;
  double? estimatedTravelTimeByBikeInMinutes;
  double? estimatedTravelTimeByFootInMinutes;
  String? distanceCategory;
  int? daysSincePosted;

  JobOfferContentModel({
    required this.jobOffer,
    this.distanceInKm,
    this.isExactMatch,
    this.matchingScore,
    this.matchingCriteria,
    this.missingUserData,
    this.estimatedTravelTimeByCarInMinutes,
    this.estimatedTravelTimeByBikeInMinutes,
    this.estimatedTravelTimeByFootInMinutes,
    this.distanceCategory,
    this.daysSincePosted,
  });

  factory JobOfferContentModel.fromJson(Map<String, dynamic> json) {
    return JobOfferContentModel(
      jobOffer: JobOfferModel.fromJson(json["jobOffer"]),
      distanceInKm: (json["distanceInKm"] as num?)?.toDouble(),
      isExactMatch: json["isExactMatch"] as bool?,
      matchingScore: (json["matchingScore"] as num?)?.toDouble(),
      matchingCriteria: (json["matchingCriteria"] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      missingUserData: (json["missingUserData"] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      estimatedTravelTimeByCarInMinutes:
      (json["estimatedTravelTimeByCarInMinutes"] as num?)?.toDouble(),
      estimatedTravelTimeByBikeInMinutes:
      (json["estimatedTravelTimeByBikeInMinutes"] as num?)?.toDouble(),
      estimatedTravelTimeByFootInMinutes:
      (json["estimatedTravelTimeByFootInMinutes"] as num?)?.toDouble(),
      distanceCategory: json["distanceCategory"] as String?,
      daysSincePosted: json["daysSincePosted"] as int?,
    );
  }
}