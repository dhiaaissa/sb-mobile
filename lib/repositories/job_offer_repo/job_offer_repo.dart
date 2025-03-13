import 'package:sabeel/models/JobOfferModel.dart';

import '../../models/jobOfferModelPaginated.dart';

abstract class JobOfferRepo {
  Future<JobOfferPaginationModel> getAllJobOffers(int page);
  Future<List<JobOfferModel>> getAllJobOffersWithMatch();
  Future<JobOfferModel> getTrainingById(String id);
  Future<List<JobOfferModel>> getAllTrainingsPaginated();

}