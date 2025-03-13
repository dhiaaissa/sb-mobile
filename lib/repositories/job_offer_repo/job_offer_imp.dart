import 'package:flutter/cupertino.dart';
import 'package:sabeel/models/JobOfferModel.dart';
import 'package:sabeel/models/jobOfferModelPaginated.dart';
import 'package:sabeel/repositories/job_offer_repo/job_offer_repo.dart';

import '../../data/local/shared_preferences.dart';
import '../../data/remote/ApiEndPoints.dart';
import '../../data/remote/AppExceptions.dart';
import '../../data/remote/network/BaseApiService.dart';
import '../../data/remote/network/NetworkApiService.dart';

class JobOfferIMP implements JobOfferRepo {

  final BaseApiService _apiService = NetworkApiService();
  final ApiEndPoints _apiEndPoints = ApiEndPoints();

  @override
  Future<JobOfferPaginationModel> getAllJobOffers(int page) async {
    final String url = ApiEndPoints.getAllJobOffers();
    final queryParams = {
      "page" : page
    };
    try {
      final response = await _apiService.get(url, queryParams: queryParams);
      print("Response: $response");

      if (response is Map<String, dynamic>) {
        return JobOfferPaginationModel.fromJson(response);
      } else {
        throw FetchDataException("Unexpected response format");
      }
    } catch (e) {
      print("Error: $e");
      rethrow;
    }
  }

  @override
  Future<List<JobOfferModel>> getAllTrainingsPaginated() {
    // TODO: implement getAllTrainingsPaginated
    throw UnimplementedError();
  }

  @override
  Future<JobOfferModel> getTrainingById(String id) {
    // TODO: implement getTrainingById
    throw UnimplementedError();
  }

  @override
  Future<List<JobOfferModel>> getAllJobOffersWithMatch() async {
    final String url = ApiEndPoints.getAllJobsWithMatch();
    String? token = await GlobalPreferences().getToken();
    final headers = {
      'Authorization': 'Bearer $token',
    };
    try {
      final response = await _apiService.get(url, headers: headers);
      debugPrint(response.toString(), wrapWidth: 1024);
      dynamic responseParsed = response["content"];
      if (responseParsed is List) {
        return responseParsed
            .map((e) =>
            JobOfferModel.fromJson(e["jobOffer"] as Map<String, dynamic>))
            .toList();
      } else {
        throw FetchDataException("Unexpected response format");
      }
    } catch (e) {
      print("error $e");
      rethrow;
    }
  }

}