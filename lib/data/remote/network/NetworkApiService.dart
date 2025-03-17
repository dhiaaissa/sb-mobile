import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:sabeel/data/remote/AppExceptions.dart';
import 'package:sabeel/data/remote/network/BaseApiService.dart';

class NetworkApiService extends BaseApiService {
  final Dio _dio = Dio();

  @override
  Future<dynamic> get(String url,
      {Map<String, String>? headers, Map<String, dynamic>? queryParams}) async {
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

      return response.data;
    } catch (e) {
      print("Error: $e");
      throw Exception("Failed to fetch data");
    }
  }


  @override
  Future<dynamic> post(String url, dynamic data,
      {Map<String, String>? headers, Map<String, dynamic>? queryParams}) async {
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
        options: Options(headers: headers),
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
      {Map<String, String>? headers}) async {
    try {
      Response response = await _dio.put(
        url,
        data: data,
        options: Options(headers: headers),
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
  Future<dynamic> delete(String url) async {
    try {
      Response response = await _dio.delete(url);
      return response.data;
    } catch (e) {
      throw FetchDataException('Error occurred while deleting data');
    }
  }

  @override
  Future<dynamic> patch(String url, dynamic data,
      {Map<String, String>? headers}) async {
    try {
      Response response = await _dio.patch(
        url,
        data: data,
        options: Options(headers: headers),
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
      {Map<String, String>? headers, Map<String, dynamic>? queryParams}) async {
    try {
      queryParams ??= {};
      Uri finalUri = Uri.parse(url).replace(
        queryParameters: queryParams.map((key, value) =>
            MapEntry(key, value.toString())),
      );
      print("Final URL: $finalUri");
      Response response = await _dio.get(
        finalUri.toString(),
        options: Options(headers: headers),
      );
      return response.data;
    } catch (e) {
      print("Error: $e");
      throw Exception("Failed to fetch data");
    }
  }
}
