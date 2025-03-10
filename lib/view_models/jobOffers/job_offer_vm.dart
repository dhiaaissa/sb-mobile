import 'package:flutter/cupertino.dart';
import 'package:sabeel/models/JobOfferModel.dart';
import 'package:sabeel/repositories/job_offer_repo/job_offer_repo.dart';

import '../../data/remote/ApiResponse.dart';

class JobOfferVM extends ChangeNotifier {

  late JobOfferRepo jobOfferRepo;

  JobOfferVM({required this.jobOfferRepo});


  ApiResponse<List<JobOfferModel>> jobOfferResponse = ApiResponse.loading();

  void _setJobOfferList(ApiResponse<List<JobOfferModel>> response) {
    debugPrint("job offer list response : $response");
    jobOfferResponse = response;
    notifyListeners();
  }

  Future<List<JobOfferModel>> getJobOffers() async {
    try {
      List<JobOfferModel> jobOffers = await jobOfferRepo.getAllTrainings();

      _setJobOfferList(ApiResponse.completed(jobOffers));
      notifyListeners();
      return jobOffers;
    } catch (e) {
      _setJobOfferList(ApiResponse.error(e.toString()));
      notifyListeners();
      return [];
    }
  }



}