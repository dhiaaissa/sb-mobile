import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/models/trainingModel.dart';
import 'package:sabeel/models/trainingModelPaginated.dart';
import 'package:sabeel/repositories/training_repo/training_repo.dart';
import '../../data/remote/ApiEndPoints.dart';
import '../../data/remote/AppExceptions.dart';
import '../../data/remote/network/BaseApiService.dart';
import '../../data/remote/network/NetworkApiService.dart';

class TrainingRepoIMP implements TrainingRepo {
  final BaseApiService _apiService = NetworkApiService();
  final ApiEndPoints _apiEndPoints = ApiEndPoints();

  @override
  Future<TrainingModelPaginated> getAllTrainings(int page) async {
    final String url = ApiEndPoints.getAllTrainings();
    final queryParams = {
      "page" : page
    };
    try {
      final response = await _apiService.get(url, queryParams: queryParams);
      print("Response: $response");

      if (response is Map<String, dynamic>) {
        return TrainingModelPaginated.fromJson(response);
      } else {
        throw FetchDataException("Unexpected response format");
      }
    } catch (e) {
      print("error $e");
      rethrow;
    }
  }

  @override
  Future<TrainingModel> getTrainingById(String id) async {
    final String url = ApiEndPoints.getTrainingById(id);
    try {
      final response = await _apiService.get(url);
      print("Response: $response");
      if (response is Map<String, dynamic>) {
        return TrainingModel.fromJson(response);
      } else {
        throw FetchDataException("Unexpected response format");
      }
    } catch (e) {
      print("error $e");
      rethrow;
    }
  }

  @override
  Future<List<TrainingModel>> getAllTrainingsPaginated() {
    // TODO: implement getAllTrainingsPaginated
    throw UnimplementedError();
  }

  @override
  Future<List<TrainingModel>> getAllTrainingsWithMatch() async {
    final String url = ApiEndPoints.getAllTrainingsWithMatch();
    String? token = await GlobalPreferences().getToken();
    print(token);
    final headers = {
      'Authorization': 'Bearer $token',
    };

    try {
      final response = await _apiService.get(url, headers: headers);
      dynamic responseParsed = response["content"];
      if (responseParsed is List) {
        return responseParsed
            .map((e) =>
                TrainingModel.fromJson(e["training"] as Map<String, dynamic>))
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
