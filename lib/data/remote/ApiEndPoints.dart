
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiEndPoints {
  static String baseUrl = dotenv.env['BASE_URL']!;

  ///code pin/qr code
  static String verifyPincode(String code) => "$baseUrl/codes/verify/$code";


  ///profiling
  static String uploadUserTraining (String userId) => "$baseUrl/users/profile/training?userId=$userId";

  static String uploadUserWorkexperience (String userId) => "$baseUrl/users/profile/work-experience?userId=$userId";

  static String uploadUserConstraints (String userId) => "$baseUrl/users/profile/training?userId=$userId";

  static String uploadEducationLevel(String userId) => "$baseUrl/users/profile/education?userId=$userId";



  /// profiling get
  static String getUserTraining (String userId) => "$baseUrl/users/profile/training/$userId";

  static String getUserWorkexperience (String userId) => "$baseUrl/users/profile/workexperience/$userId";

  static String getUserConstraints (String userId) => "$baseUrl/users/profile/training/$userId";

  static String getEducationLevel(String userId) => "$baseUrl/users/profile/education/$userId";


  ///user

  static String getCurrentUser() => "$baseUrl/users/me";


  static String updateUserProfile() => "$baseUrl/users/upload-personal-information";

  static String updateProfilePicture() => "$baseUrl/users/profile-picture";

  ///RESOURCES
  static String getSocialSupportResources({
    int size = 10,
    String search = "",
    int page = 0,
    String sort = "id",
    String sortDirection = "ASC",
  }) =>
      "$baseUrl/resources/page/social-support?size=$size&search=$search&page=$page&sort=$sort&sortDirection=$sortDirection";

  static String getPsychologicalSupportResources({
    int size = 10,
    String search = "",
    int page = 0,
    String sort = "id",
    String sortDirection = "ASC",
  }) =>
      "$baseUrl/resources/page/psychological-support?size=$size&search=$search&page=$page&sort=$sort&sortDirection=$sortDirection";
  static String getFinancialSupportResources({
    int size = 10,
    String search = "",
    int page = 0,
    String sort = "id",
    String sortDirection = "ASC",
  }) =>
      "$baseUrl/resources/page/financial-support?size=$size&search=$search&page=$page&sort=$sort&sortDirection=$sortDirection";


  static String getDirectories() =>
     "$baseUrl/directories/page";

  static String getPlaceSuggestions()
    => "$baseUrl/places/autocomplete";


  static String getPlaceDetails()
  => "$baseUrl/places/details";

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
  static String getTrainingById(String trainingId) => "$baseUrl/trainings/$trainingId";

  static String logout() => "/realms/Sabeel/protocol/openid-connect/logout";




}
