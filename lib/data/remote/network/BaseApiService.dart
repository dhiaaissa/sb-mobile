abstract class BaseApiService {
  
  Future<dynamic> get(String url, {Map<String, String>? headers,Map<String, dynamic>? queryParams});
  Future<dynamic> post(String url, dynamic data, {Map<String, String>? headers,Map<String, dynamic>? queryParams});
  Future<dynamic> getDirectory(String url, {Map<String, String>? headers,Map<String, dynamic>? queryParams});
  Future<dynamic> put(String url, dynamic data, {Map<String, String>? headers});
  Future<dynamic> delete(String url);
  Future<dynamic> patch(String url, dynamic data, {Map<String, String>? headers});


}
