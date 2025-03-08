import '../../models/trainingModel.dart';

abstract class TrainingRepo {

  Future<List<TrainingModel>> getAllTrainings();
  Future<TrainingModel> getTrainingById(String id);
  Future<List<TrainingModel>> getAllTrainingsPaginated();
}
