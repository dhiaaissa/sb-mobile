import 'package:flutter/cupertino.dart';
import 'package:sabeel/models/jobModels/JobOfferModel.dart';
import 'package:sabeel/repositories/job_offer_repo/job_offer_repo.dart';

import '../../data/local/shared_preferences.dart';
import '../../data/remote/ApiEndPoints.dart';
import '../../data/remote/AppExceptions.dart';
import '../../data/remote/network/BaseApiService.dart';
import '../../data/remote/network/NetworkApiService.dart';
import '../../models/jobModels/jobOfferModelPaginated.dart';

class JobOfferIMP implements JobOfferRepo {

  final BaseApiService _apiService = NetworkApiService();
  final ApiEndPoints _apiEndPoints = ApiEndPoints();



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
  Future<JobOfferPaginationModel> getAllJobOffersWithMatch(Map<String,dynamic> queryParams) async {
    final String url = ApiEndPoints.getAllJobsWithMatch();
    String? token = await GlobalPreferences().getToken();
    final headers = {
      'Authorization': 'Bearer $token',
    };
    try {
      final response = await _apiService.get(url, queryParams: queryParams,headers: headers);
      print("Response: $response");

      return JobOfferPaginationModel.fromJson(response);
    } catch (e) {
      print("error $e");
      rethrow;
    }
  }

}