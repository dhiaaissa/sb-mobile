import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/AppExceptions.dart';
import 'package:sabeel/data/remote/network/BaseApiService.dart';

class NetworkApiService extends BaseApiService {
  final Dio _dio = Dio();
  final keycloakBaseUrl = dotenv.env['KEYCLOAK_BASE_URL']!;

  NetworkApiService() {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Check for custom flag to skip adding token
        final requiresToken = options.extra['requiresToken'] ?? true;

        if (requiresToken) {
          await _addTokenToRequest(options);
        }
        return handler.next(options);
      },
      onResponse: (response, handler) {
        return handler.next(response);
      },
      onError: (DioException error, handler) async {
        if (error.response?.statusCode == 401) {
          debugPrint("401 Error intercepted");

          try {
            final refreshedToken = await _refreshToken();
            if (refreshedToken != null) {
              final requestOptions = error.requestOptions;

              // Retry with new token
              requestOptions.headers['Authorization'] = 'Bearer $refreshedToken';

              // Use a fresh Dio instance to avoid re-triggering interceptor
              final freshDio = Dio();
              final response = await freshDio.fetch(requestOptions);
              return handler.resolve(response);
            } else {
              // Token refresh failed, maybe logout user
              debugPrint("Token refresh failed. Logging out?");
              return handler.reject(error);
            }
          } catch (e) {
            debugPrint("Exception during token refresh: $e");
            return handler.reject(error);
          }
        }

        return handler.next(error);
      },
    ));
  }


  Future<void> _addTokenToRequest(RequestOptions options) async {
    final token = await GlobalPreferences().getToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    //  options.headers['Authorization'] = 'Bearer invalid_token';
      debugPrint('Added token to request');
    } else {
      debugPrint('No token found for request.');
    }
  }
  Future<String?> _refreshToken() async {
    try {
      // Create a fresh Dio instance WITHOUT interceptors
      Dio refreshDio = Dio();

      final refreshToken = await GlobalPreferences().getRefreshToken();
      // Make the request to refresh the token
      final response = await refreshDio.post(
        '$keycloakBaseUrl/realms/Sabeel/protocol/openid-connect/token',
        options: Options(
          headers: {'Content-Type': 'application/x-www-form-urlencoded'}, // Keycloak usually needs this
        ),
        data: {
          'grant_type': 'refresh_token',
          'refresh_token': refreshToken,
          'client_id': "sabeel-mobile-app",
          'scope':"openid"
        },
      );
      print("my response $response");
      final newToken = response.data['access_token'];
      final newRefreshToken = response.data['refresh_token'];
      // Store the new tokens in storage
      await GlobalPreferences().saveToken(newToken);
      await GlobalPreferences().saveRefreshToken(newRefreshToken);

      return newToken;
    } catch (e) {
      debugPrint('Failed to refresh token: $e');
      return null;
    }
  }

  @override
  Future<dynamic> get(String url,
      {Map<String, String>? headers, Map<String, dynamic>? queryParams,Options? options}) async {
    try {
      queryParams ??= {};
      Uri finalUri = Uri.parse(url).replace(
          queryParameters: queryParams.map((key, value) =>
              MapEntry(key, value.toString())));
      print("Final URL: $finalUri");
      Response response = await _dio.get(
        finalUri.toString(),
        options: Options(headers: headers),
      );
      debugPrint("resp : ${response.data}", wrapWidth: 1024);
      return response.data;
    } catch (e) {
      print("Error: $e");
      throw Exception("Failed to fetch data");
    }
  }


  @override
  Future<dynamic> post(String url, dynamic data,
      {Map<String, String>? headers, Map<String, dynamic>? queryParams,Options? options}) async {
    try {
      queryParams ??= {};
      Uri finalUri = Uri.parse(url).replace(
          queryParameters: queryParams.map((key, value) =>
              MapEntry(key, value.toString())));
      print("Final URL: $finalUri");
      Response response = await _dio.post(
        finalUri.toString(),
        data: data,
        queryParameters: queryParams,
        options:options != null ? options: Options(headers: headers),
      );
      debugPrint(" API Response: ${response.statusCode}");
      debugPrint(" API Response: ${response.data}");
      return response;
    } catch (e) {
      if (e is DioException) {
        debugPrint(" API Error at $url: ${e.message}");
        if (e.response != null) {
          debugPrint(" Response Status: ${e.response?.statusCode}");
          debugPrint(" Response Data: ${e.response?.data}");
        }
        throw FetchDataException("Server error: ${e.response?.data}");
      } else {
        debugPrint(" Unknown API Error: ${e.toString()}");
        throw FetchDataException("Unexpected error: ${e.toString()}");
      }
    }
  }


  @override
  Future<dynamic> put(String url, dynamic data,
      {Map<String, String>? headers,Options? options}) async {
    try {
      Response response = await _dio.put(
        url,
        data: data,
        options:options != null ? options: Options(headers: headers),
      );
      debugPrint(" API Response: ${response.data}");
      return response.data;
    } catch (e) {
      if (e is DioException) {
        debugPrint(" API Error at $url: ${e.message}");
        if (e.response != null) {
          debugPrint(" Response Status: ${e.response?.statusCode}");
          debugPrint(" Response Data: ${e.response?.data}");
        }
        throw FetchDataException("Server error: ${e.response?.data}");
      } else {
        debugPrint(" Unknown API Error: ${e.toString()}");
        throw FetchDataException("Unexpected error: ${e.toString()}");
      }
    }
  }

  @override
  Future<dynamic> delete(String url,Options? options) async {
    try {
      Response response = await _dio.delete(url);
      return response.data;
    } catch (e) {
      throw FetchDataException('Error occurred while deleting data');
    }
  }

  @override
  Future<dynamic> patch(String url, dynamic data,
      {Map<String, String>? headers,Options? options}) async {
    try {
      Response response = await _dio.patch(
        url,
        data: data,
        options:options != null ? options: Options(headers: headers),
      );
      debugPrint(" API Response: ${response.data}");
      return response.data;
    } catch (e) {
      if (e is DioException) {
        debugPrint(" API Error at $url: ${e.message}");
        if (e.response != null) {
          debugPrint(" Response Status: ${e.response?.statusCode}");
          debugPrint(" Response Data: ${e.response?.data}");
        }
        throw FetchDataException("Server error: ${e.response?.data}");
      } else {
        debugPrint(" Unknown API Error: ${e.toString()}");
        throw FetchDataException("Unexpected error: ${e.toString()}");
      }
    }
  }


  @override
  Future getDirectory(String url,
      {Map<String, String>? headers, Map<String, dynamic>? queryParams,Options? options}) async {
    try {
      queryParams ??= {};
      Uri finalUri = Uri.parse(url).replace(
        queryParameters: queryParams.map((key, value) =>
            MapEntry(key, value.toString())),
      );
      print("Final URL: $finalUri");
      Response response = await _dio.get(
        finalUri.toString(),
        options:options != null ? options: Options(headers: headers),
      );
      return response.data;
    } catch (e) {
      print("Error: $e");
      throw Exception("Failed to fetch data");
    }
  }
}
