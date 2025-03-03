
class ApiEndPoints {
  static const String baseUrl = "http://192.168.1.15:8081/api/v1";

  ///code pin/qr code
  static String verifyPincode(String code) => "$baseUrl/codes/verify/$code";


  static String uploadUserTraining (String userId) => "$baseUrl/users/profile/training?userId=$userId";


  static String uploadUserWorkexperience (String userId) => "$baseUrl/users/profile/work-experience?userId=$userId";


  static String uploadUserConstraints (String userId) => "$baseUrl/users/profile/training?userId=$userId";
  
  static String uploadUserTraining (String userId) => "$baseUrl/upload/training?userId=$userId";


  static String uploadUserWorkexperience (String userId) => "$baseUrl/upload/workexperience?userId=$userId";


  static String uploadUserConstraints (String userId) => "$baseUrl/upload/training?userId=$userId";


  static String uploadEducationLevel(String userId) => "$baseUrl//users/profile/education?userId=$userId";

  /// profiling get
  static String getUserTraining (String userId) => "$baseUrl/users/profile/training/$userId";


  static String getUserWorkexperience (String userId) => "$baseUrl/users/profile/workexperience/$userId";


  static String getUserConstraints (String userId) => "$baseUrl/users/profile/training/=$userId";


  static String getEducationLevel(String userId) => "$baseUrl/users/profile/education?userId=$userId";

  /// profiling get
  static String getUserTraining (String userId) => "$baseUrl/users/profile/training/$userId";


  static String getUserWorkexperience (String userId) => "$baseUrl/users/profile/work-experience/$userId";


  static String getUserConstraints (String userId) => "$baseUrl/users/profile/training/$userId";


  static String getEducationLevel(String userId) => "$baseUrl/users/profile/education/$userId";

}
