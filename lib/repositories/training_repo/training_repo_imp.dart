import 'package:sabeel/models/trainingModel.dart';
import 'package:sabeel/repositories/training_repo/training_repo.dart';
import '../../data/remote/ApiEndPoints.dart';
import '../../data/remote/AppExceptions.dart';
import '../../data/remote/network/BaseApiService.dart';
import '../../data/remote/network/NetworkApiService.dart';

class TrainingRepoIMP implements TrainingRepo {

  final BaseApiService _apiService = NetworkApiService();
  final ApiEndPoints _apiEndPoints = ApiEndPoints();

  @override
  Future<List<TrainingModel>> getAllTrainings() async {
    final String url = ApiEndPoints.getAllTrainings();
    try {
      final response = await _apiService.get(url);
      print("Response: $response");
      if (response is List) {
        return response.map((e) => TrainingModel.fromJson(e as Map<String, dynamic>)).toList();
      } else {
        throw FetchDataException("Unexpected response format");
      }

    } catch (e){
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
    } catch (e){
      print("error $e");
      rethrow;
    }
  }

  @override
  Future<List<TrainingModel>> getAllTrainingsPaginated() {
    // TODO: implement getAllTrainingsPaginated
    throw UnimplementedError();
  }


  
}