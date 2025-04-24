
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiEndPoints {
  static String baseUrl = dotenv.env['BASE_URL']!;

  ///code pin/qr code
  static String verifyPincode(String code) => "$baseUrl/codes/verify/$code";


  ///profiling
  static String uploadUserTraining(String userId) =>
      "$baseUrl/users/profile/training?userId=$userId";

  static String uploadUserWorkexperience(String userId) =>
      "$baseUrl/users/profile/work-experience?userId=$userId";

  static String uploadUserConstraints(String userId) =>
      "$baseUrl/users/profile/user-constraint?userId=$userId";

  static String uploadEducationLevel(String userId) =>
      "$baseUrl/users/profile/education?userId=$userId";


  /// profiling get
  static String getUserTraining(String userId) =>
      "$baseUrl/users/profile/training/$userId";

  static String getUserWorkexperience(String userId) =>
      "$baseUrl/users/profile/work-experience/$userId";

  static String getUserConstraints(String userId) =>
      "$baseUrl/users/profile/user-constraint/$userId";

  static String getEducationLevel(String userId) =>
      "$baseUrl/users/profile/education/$userId";


  ///user

  static String getCurrentUser() => "$baseUrl/users/me";


  static String updateUserProfile() => "$baseUrl/users/update-profile";

  static String updateProfilePicture() => "$baseUrl/users/profile-picture";

  ///RESOURCES
  static String getSocialSupportResources() =>
      "$baseUrl/resources/page/social-support";

  static String getPsychologicalSupportResources() =>
      "$baseUrl/resources/page/psychological-support";

  static String getFinancialSupportResources() =>
      "$baseUrl/resources/page/financial-support";


  static String getDirectories() =>
      "$baseUrl/directories/page";

  static String getPlaceSuggestions() => "$baseUrl/places/autocomplete";


  static String getPlaceDetails() => "$baseUrl/places/details";

  static String getSingleFinancialSupport(String id) =>
      "$baseUrl/resources/financial-support/$id";

  static String getSinglepsychologicalSupport(String id) =>
      "$baseUrl/resources/psychological-support/$id";

  static String getSinglesocialsocialSupport(String id) =>
      "$baseUrl/resources/social-support/$id";


  static String getSingledirectories(String id) =>
      "$baseUrl/directories/$id";


  static String getAllJobOffers() => "$baseUrl/matching/job-offers";

  static String getAllTrainings() => "$baseUrl/trainings/page";

  static String getAllTrainingsWithMatch() => "$baseUrl/matching/trainings";

  static String getAllJobsWithMatch() => "$baseUrl/matching/job-offers";

  static String getTrainingById(String trainingId) =>
      "$baseUrl/trainings/$trainingId";

  static String getAllSurveys() => "$baseUrl/surveys/all";

  static String logout() => "/realms/Sabeel/protocol/openid-connect/logout";

  static String answerSurvey(String surveyId) =>
      '$baseUrl/surveys/answer/$surveyId';

  static String getSurveyStatus() => '$baseUrl/surveys/status';

// recommended social supp

  static String getRecommendedsocialSupp() =>
      "$baseUrl/resources/psychological-support/recommended";


  //nearby
  static String getNearbySocialSupp () =>
      "$baseUrl/resources/social-support/nearby";

  static String getNearbyPsySupp () =>
      "$baseUrl/resources/psychological-support/nearby";
}