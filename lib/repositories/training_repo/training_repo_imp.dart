import 'package:sabeel/models/trainingModel.dart';
import 'package:sabeel/repositories/training_repo/training_repo.dart';
import '../../data/remote/ApiEndPoints.dart';
import '../../data/remote/network/BaseApiService.dart';
import '../../data/remote/network/NetworkApiService.dart';

class TrainingRepoIMP implements TrainingRepo {

  final BaseApiService _apiService = NetworkApiService();
  final ApiEndPoints _apiEndPoints = ApiEndPoints();

  @override
  Future<List<TrainingModel>> getAllTrainings() {
    // TODO: implement getAllTrainings
    throw UnimplementedError();
  }

  @override
  Future<TrainingModel> getTrainingById(String id) {
    // TODO: implement getTrainingById
    throw UnimplementedError();
  }

  @override
  Future<List<TrainingModel>> getAllTrainingsPaginated() {
    // TODO: implement getAllTrainingsPaginated
    throw UnimplementedError();
  }


  
}