import '../../models/trainingModels/trainingModel.dart';
import '../../models/trainingModels/trainingModelPaginated.dart';

abstract class TrainingRepo {

  Future<TrainingModelPaginated> getAllTrainingsWithMatch(Map<String,dynamic> queryParams);
  Future<TrainingModel> getTrainingById(String id);
  Future<List<TrainingModel>> getAllTrainingsPaginated();
}
