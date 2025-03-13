abstract class BaseApiService {
  Future<dynamic> get(String url, {required Map<String, String> headers});
  Future<dynamic> post(String url, dynamic data, {Map<String, String>? headers});
  Future<dynamic> put(String url, dynamic data, {Map<String, String>? headers});
  Future<dynamic> delete(String url);
  Future<dynamic> patch(String url, dynamic data, {Map<String, String>? headers});


}
