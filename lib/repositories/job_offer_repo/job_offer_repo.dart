import 'package:sabeel/models/JobOfferModel.dart';

abstract class JobOfferRepo {
  Future<List<JobOfferModel>> getAllTrainings();
  Future<JobOfferModel> getTrainingById(String id);
  Future<List<JobOfferModel>> getAllTrainingsPaginated();
}