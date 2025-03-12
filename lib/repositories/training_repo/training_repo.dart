import '../../models/trainingModel.dart';
import '../../models/trainingModelPaginated.dart';

abstract class TrainingRepo {

  Future<TrainingModelPaginated> getAllTrainings(int page);
  Future<List<TrainingModel>> getAllTrainingsWithMatch();
  Future<TrainingModel> getTrainingById(String id);
  Future<List<TrainingModel>> getAllTrainingsPaginated();
}
