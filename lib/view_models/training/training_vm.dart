import 'package:flutter/cupertino.dart';
import 'package:sabeel/models/trainingModel.dart';
import 'package:sabeel/repositories/training_repo/training_repo.dart';
import 'package:sabeel/repositories/training_repo/training_repo_imp.dart';

import '../../data/remote/ApiResponse.dart';

class TrainingVM extends ChangeNotifier {

  late TrainingRepo trainingRepo;

  TrainingVM({required this.trainingRepo});


  ApiResponse<List<TrainingModel>> trainingListResponse = ApiResponse.loading();


  void _setTrainingList(ApiResponse<List<TrainingModel>> response) {
    debugPrint("training list response : $response");
    trainingListResponse = response;
    notifyListeners();
  }

  Future<List<TrainingModel>> getTrainingOffers() async {
    try {
      List<TrainingModel> trainingOffers = await trainingRepo.getAllTrainings();

      _setTrainingList(ApiResponse.completed(trainingOffers));
      notifyListeners();
      return trainingOffers;
    } catch (e) {
      _setTrainingList(ApiResponse.error(e.toString()));
      notifyListeners();
      return [];
    }
  }

}