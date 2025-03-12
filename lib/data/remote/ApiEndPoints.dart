
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiEndPoints {
  static String baseUrl = dotenv.env['BASE_URL']!;

  ///code pin/qr code
  static String verifyPincode(String code) => "$baseUrl/codes/verify/$code";


  static String uploadUserTraining (String userId) => "$baseUrl/users/profile/training?userId=$userId";


  static String uploadUserWorkexperience (String userId) => "$baseUrl/users/profile/work-experience?userId=$userId";


  static String uploadUserConstraints (String userId) => "$baseUrl/users/profile/training?userId=$userId";

  static String uploadEducationLevel(String userId) => "$baseUrl//users/profile/education?userId=$userId";

  /// profiling get
  static String getUserTraining (String userId) => "$baseUrl/users/profile/training/$userId";


  static String getUserWorkexperience (String userId) => "$baseUrl/users/profile/workexperience/$userId";


  static String getUserConstraints (String userId) => "$baseUrl/users/profile/training/=$userId";


  static String getEducationLevel(String userId) => "$baseUrl/users/profile/education?userId=$userId";

  static String getAllJobOffers() => "$baseUrl/job-offers/page";
  static String getAllTrainings() => "$baseUrl/trainings/page";
  static String getAllTrainingsWithMatch() => "$baseUrl/matching/trainings";
  static String getAllJobsWithMatch() => "$baseUrl/matching/job-offers";
  static String getTrainingById(String trainingId) => "$baseUrl/trainings/$trainingId";



}
