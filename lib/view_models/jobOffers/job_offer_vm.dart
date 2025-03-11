import 'package:flutter/cupertino.dart';
import 'package:sabeel/models/JobOfferModel.dart';
import 'package:sabeel/repositories/job_offer_repo/job_offer_repo.dart';

import '../../data/remote/ApiResponse.dart';
import '../../models/jobOfferModelPaginated.dart';

class JobOfferVM extends ChangeNotifier {

  late JobOfferRepo jobOfferRepo;

  JobOfferVM({required this.jobOfferRepo});


  ApiResponse<JobOfferPaginationModel> jobOfferResponse = ApiResponse.loading();
  ApiResponse<List<JobOfferModel>> jobOfferResponseWithMatch = ApiResponse.loading();

  void _setJobOfferList(ApiResponse<JobOfferPaginationModel> response) {
    debugPrint("job offer list response : ${response.status}");
    jobOfferResponse = response;
    notifyListeners();
  }
  void _setJobOfferListWithMatch(ApiResponse<List<JobOfferModel>> response) {
    debugPrint("job offer list with match response : ${response.status}");
    jobOfferResponseWithMatch = response;
    notifyListeners();
  }
  Future<JobOfferPaginationModel> getJobOffers(int page) async {
    try {
      JobOfferPaginationModel jobOffers = await jobOfferRepo.getAllJobOffers(page);

      _setJobOfferList(ApiResponse.completed(jobOffers));
      notifyListeners();
      return jobOffers;
    } catch (e) {
      _setJobOfferList(ApiResponse.error(e.toString()));
      notifyListeners();
      return JobOfferPaginationModel();
    }
  }
  Future<List<JobOfferModel>> getJobOffersWithMatch() async {
    try {
      List<JobOfferModel> jobOffers = await jobOfferRepo.getAllJobOffersWithMatch();

      _setJobOfferListWithMatch(ApiResponse.completed(jobOffers));
      notifyListeners();
      return jobOffers;
    } catch (e) {
      _setJobOfferListWithMatch(ApiResponse.error(e.toString()));
      notifyListeners();
      return [];
    }
  }


}