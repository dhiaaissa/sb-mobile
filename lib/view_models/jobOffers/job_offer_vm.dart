import 'package:flutter/cupertino.dart';
import 'package:sabeel/models/jobModels/JobOfferModel.dart';
import 'package:sabeel/repositories/job_offer_repo/job_offer_repo.dart';

import '../../data/remote/ApiResponse.dart';
import '../../models/jobModels/jobOfferModelPaginated.dart';

class JobOfferVM extends ChangeNotifier {

  late JobOfferRepo jobOfferRepo;

  JobOfferVM({required this.jobOfferRepo});


  ApiResponse<JobOfferPaginationModel> jobOfferResponseWithMatch = ApiResponse.loading();

  void _setJobOfferListWithMatch(ApiResponse<JobOfferPaginationModel> response) {
    debugPrint("job offer list with match response : ${response.status}");
    jobOfferResponseWithMatch = response;
    notifyListeners();
  }

  Future<JobOfferPaginationModel> getJobOffersWithMatch(Map<String,dynamic> queryParams) async {
    try {
      JobOfferPaginationModel jobOffers = await jobOfferRepo.getAllJobOffersWithMatch(queryParams);

      _setJobOfferListWithMatch(ApiResponse.completed(jobOffers));
      notifyListeners();
      return jobOffers;
    } catch (e) {
      _setJobOfferListWithMatch(ApiResponse.error(e.toString()));
      notifyListeners();
      return JobOfferPaginationModel();
    }
  }


}