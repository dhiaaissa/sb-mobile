
class ApiEndPoints {
  static const String baseUrl = "http://192.168.1.241:8081/api/v1";


  ///code pin/qr code
  static String verifyPincode(String code) => "$baseUrl/codes/verify/$code";

  /// profiling
  static String uploadUserTraining (String userid) => "$baseUrl/upload/training/$userid";


  static String uploadUserWorkexperience (String userid) => "$baseUrl/upload/workexperience/$userid";


  static String uploadUserConstraints (String userid) => "$baseUrl/upload/training/$userid";


  static String uploadEducationLevel(String userId) => "$baseUrl/users/profile/education?userId=$userId";

}
