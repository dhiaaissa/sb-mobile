import 'package:sabeel/models/trainingModels/trainingModel.dart';

class TrainingContent {
  TrainingModel? training;
  double? distanceInMeters;
  double? distanceInKm;
  double? estimatedTravelTimeByCarInMinutes;
  double? estimatedTravelTimeByBikeInMinutes;
  double? estimatedTravelTimeByFootInMinutes;
  String? distanceCategory;
  int? daysSincePosted;

  TrainingContent({
    this.training,
    this.distanceInMeters,
    this.distanceInKm,
    this.estimatedTravelTimeByCarInMinutes,
    this.estimatedTravelTimeByBikeInMinutes,
    this.estimatedTravelTimeByFootInMinutes,
    this.distanceCategory,
    this.daysSincePosted,
  });

  factory TrainingContent.fromJson(Map<String, dynamic>? json) {
    return TrainingContent(
      training: json?['training'] != null
          ? TrainingModel.fromJson(json?['training'])
          : null,
      distanceInMeters: (json?['distanceInMeters'] as num?)?.toDouble(),
      distanceInKm: (json?['distanceInKm'] as num?)?.toDouble(),
      estimatedTravelTimeByCarInMinutes:
      (json?['estimatedTravelTimeByCarInMinutes'] as num?)?.toDouble(),
      estimatedTravelTimeByBikeInMinutes:
      (json?['estimatedTravelTimeByBikeInMinutes'] as num?)?.toDouble(),
      estimatedTravelTimeByFootInMinutes:
      (json?['estimatedTravelTimeByFootInMinutes'] as num?)?.toDouble(),
      distanceCategory: json?['distanceCategory'],
      daysSincePosted: json?['daysSincePosted'],
    );
  }
}