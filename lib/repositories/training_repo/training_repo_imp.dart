import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/models/trainingModels/trainingModelPaginated.dart';
import 'package:sabeel/repositories/training_repo/training_repo.dart';
import '../../data/remote/ApiEndPoints.dart';
import '../../data/remote/AppExceptions.dart';
import '../../data/remote/network/BaseApiService.dart';
import '../../data/remote/network/NetworkApiService.dart';
import '../../models/trainingModels/trainingModel.dart';

class TrainingRepoIMP implements TrainingRepo {
  final BaseApiService _apiService = NetworkApiService();
  final ApiEndPoints _apiEndPoints = ApiEndPoints();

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
  Future<TrainingModelPaginated> getAllTrainingsWithMatch(Map<String,dynamic> queryParams) async {
    final String url = ApiEndPoints.getAllTrainingsWithMatch();
    String? token = await GlobalPreferences().getToken();
    final headers = {
      'Authorization': 'Bearer $token',
    };
    print("my query params $queryParams");
    try {
      final response = await _apiService.get(url, headers: headers,queryParams: queryParams);
      return TrainingModelPaginated.fromJson(response);
    } catch (e) {
      print("error $e");
      rethrow;
    }
  }
}
