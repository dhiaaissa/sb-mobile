import 'package:sabeel/models/JobOfferModel.dart';
import 'package:sabeel/repositories/job_offer_repo/job_offer_repo.dart';

import '../../data/remote/ApiEndPoints.dart';
import '../../data/remote/AppExceptions.dart';
import '../../data/remote/network/BaseApiService.dart';
import '../../data/remote/network/NetworkApiService.dart';

class JobOfferIMP implements JobOfferRepo {

  final BaseApiService _apiService = NetworkApiService();
  final ApiEndPoints _apiEndPoints = ApiEndPoints();

  @override
  Future<List<JobOfferModel>> getAllTrainings() async {
    final String url = ApiEndPoints.getAllJobOffers();
    try {
      final response = await _apiService.get(url);
      print("Response: $response");
      if (response is List) {
        return response.map((e) => JobOfferModel.fromJson(e as Map<String, dynamic>)).toList();
      } else {
        throw FetchDataException("Unexpected response format");
      }

    } catch (e){
      print("error $e");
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
}