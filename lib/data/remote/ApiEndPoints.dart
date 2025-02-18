class ApiEndPoints {
  static const String baseUrl = "http://192.168.1.248:8081/api/v1";


  ///
  static String verifyPincode(String code) => "$baseUrl/codes/verify/$code";
}
