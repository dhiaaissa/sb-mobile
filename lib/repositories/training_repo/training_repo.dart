import '../../models/trainingModel.dart';

abstract class TrainingRepo {

  Future<List<TrainingModel>> getAllTrainings(int page);
  Future<List<TrainingModel>> getAllTrainingsWithMatch();
  Future<TrainingModel> getTrainingById(String id);
  Future<List<TrainingModel>> getAllTrainingsPaginated();
}
