import 'package:flutter/cupertino.dart';
import 'package:sabeel/models/trainingModels/trainingModelPaginated.dart';
import 'package:sabeel/repositories/training_repo/training_repo.dart';
import 'package:sabeel/repositories/training_repo/training_repo_imp.dart';

import '../../data/remote/ApiResponse.dart';
import '../../models/trainingModels/trainingModel.dart';

class TrainingVM extends ChangeNotifier {

  late TrainingRepo trainingRepo;

  TrainingVM({required this.trainingRepo});


  ApiResponse<TrainingModelPaginated> trainingListWithMatchResponse = ApiResponse.loading();



  void _setTrainingListWithMatch(ApiResponse<TrainingModelPaginated> response) {
    debugPrint("training list response : ${response.status}");
    trainingListWithMatchResponse = response;
    notifyListeners();
  }


  Future<TrainingModelPaginated> getTrainingOffersWithMatch(Map<String,dynamic> queryParams) async {
    try {
      TrainingModelPaginated trainingOffers = await trainingRepo.getAllTrainingsWithMatch(queryParams);
      _setTrainingListWithMatch(ApiResponse.completed(trainingOffers));
      notifyListeners();
      return trainingOffers;
    } catch (e) {
      _setTrainingListWithMatch(ApiResponse.error(e.toString()));
      notifyListeners();
      return TrainingModelPaginated();
    }
  }
}