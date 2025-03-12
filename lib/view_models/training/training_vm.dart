import 'package:flutter/cupertino.dart';
import 'package:sabeel/models/trainingModel.dart';
import 'package:sabeel/models/trainingModelPaginated.dart';
import 'package:sabeel/repositories/training_repo/training_repo.dart';
import 'package:sabeel/repositories/training_repo/training_repo_imp.dart';

import '../../data/remote/ApiResponse.dart';

class TrainingVM extends ChangeNotifier {

  late TrainingRepo trainingRepo;

  TrainingVM({required this.trainingRepo});


  ApiResponse<TrainingModelPaginated> trainingListResponse = ApiResponse.loading();
  ApiResponse<List<TrainingModel>> trainingListWithMatchResponse = ApiResponse.loading();


  void _setTrainingList(ApiResponse<TrainingModelPaginated> response) {
    debugPrint("training list response : ${response.status}");
    trainingListResponse = response;
    notifyListeners();
  }
  void _setTrainingListWithMatch(ApiResponse<List<TrainingModel>> response) {
    debugPrint("training list response : ${response.status}");
    trainingListWithMatchResponse = response;
    notifyListeners();
  }

  Future<TrainingModelPaginated> getTrainingOffers(int page) async {
    try {
      TrainingModelPaginated trainingOffers = await trainingRepo.getAllTrainings(page);

      _setTrainingList(ApiResponse.completed(trainingOffers));
      notifyListeners();
      return trainingOffers;
    } catch (e) {
      _setTrainingList(ApiResponse.error(e.toString()));
      notifyListeners();
      return TrainingModelPaginated();
    }
  }

  Future<List<TrainingModel>> getTrainingOffersWithMatch() async {
    try {
      List<TrainingModel> trainingOffers = await trainingRepo.getAllTrainingsWithMatch();
      _setTrainingListWithMatch(ApiResponse.completed(trainingOffers));
      notifyListeners();
      return trainingOffers;
    } catch (e) {
      _setTrainingListWithMatch(ApiResponse.error(e.toString()));
      notifyListeners();
      return [];
    }
  }
}