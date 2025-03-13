import 'package:sabeel/models/jobModels/JobOfferModel.dart';

import '../../models/jobModels/jobOfferModelPaginated.dart';

abstract class JobOfferRepo {
  Future<JobOfferPaginationModel> getAllJobOffersWithMatch(
      Map<String, dynamic> queryParams);
  Future<JobOfferModel> getTrainingById(String id);
  Future<List<JobOfferModel>> getAllTrainingsPaginated();
}
