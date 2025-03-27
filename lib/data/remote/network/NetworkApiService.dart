import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/AppExceptions.dart';
import 'package:sabeel/data/remote/network/BaseApiService.dart';

class NetworkApiService extends BaseApiService {
  final Dio _dio = Dio();
  final keycloakBaseUrl = dotenv.env['KEYCLOAK_BASE_URL']!;

  Future<String?> checkIfTokenExpired(int exp) async {
    // Get the current time in UNIX timestamp format (seconds)
    int currentTime = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    // Compare the current time with the expiration time (exp)
    if (currentTime > exp) {
    final token =  await _refreshToken();
    return token;
    } else {

      return null;
    }
  }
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
        // Intercept the error response for 401 (Unauthorized) error code
        if (error.response?.statusCode == 401 ) {
          Map<String, dynamic> decodedToken = JwtDecoder.decode(GlobalPreferences().getToken()!);
          try {
            // If the token has expired, refresh the token
            final refreshedToken   = checkIfTokenExpired(decodedToken['exp']);
            final requestOptions = error.requestOptions;

            // Retry with the new token
            requestOptions.headers['Authorization'] = 'Bearer $refreshedToken';

            // Retry the original request using the same Dio instance to ensure interceptors are applied
            final response = await _dio.request(
              requestOptions.path,
              options: Options(
                method: requestOptions.method,
                headers: requestOptions.headers,
                extra: requestOptions.extra,
                contentType: requestOptions.contentType,
              ),
              data: requestOptions.data,
            );

            // Return the response with the refreshed token
            return handler.resolve(response);
                    } catch (e) {
            debugPrint("Exception during token refresh: $e");
            return handler.reject(error); // Reject the error if something goes wrong
          }
        }

        // If it's not a 401 error, just pass it through
        return handler.next(error);
      },
    ));
  }






  Future<void> _addTokenToRequest(RequestOptions options) async {
    final token = await GlobalPreferences().getToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    //  options.headers['Authorization'] = 'Bearer invalid_token';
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
      {Map<String, String>? headers, Map<String, dynamic>? queryParams, Options? options}) async {
    try {
      queryParams ??= {};
      Uri finalUri = Uri.parse(url).replace(
          queryParameters: queryParams.map((key, value) =>
              MapEntry(key, value.toString())));

      print("Final URL: $finalUri");

      // Send the request using Dio
      Response response = await _dio.get(
        finalUri.toString(),
        options: Options(headers: headers),
      );
      // If the response data is a String, decode it into a Map<String, dynamic>
      if (response.data is String) {
        if (response.data.isEmpty) {
          print("Response data is empty.");
          return {};  // Return an empty map or handle as needed
        }

        print("Response is a string, decoding...");

        try {
          // Try parsing the string as JSON
          return jsonDecode(response.data.toString()) as Map<String, dynamic>;
        } catch (e) {
          print("Failed to decode JSON. Response might be HTML or malformed JSON.");
          print("Raw response: ${response.data}");

          // If it's an error page (HTML), return an empty map instead of crashing
          return {};
        }
      }


      // If response data is not a String, return it as is
      return response.data;
    } catch (e) {
      print("Error: $e");
      rethrow;  // Propagate the error further up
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
