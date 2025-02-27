import 'package:flutter/material.dart';
import 'package:sabeel/data/remote/ApiResponse.dart';
import 'package:sabeel/repositories/profiling/profiling_repository.dart';

class ProfilingViewModel extends ChangeNotifier {
  final ProfilingRepository repository;
  ProfilingViewModel(this.repository);
  ApiResponse<dynamic> _response = ApiResponse.loading();
  ApiResponse<dynamic> get response => _response;

  Future <void> uploadUserTraining (String userId , List<Map<String, dynamic>> trainingData) async{
    try {
      debugPrint("Sending user id: $userId");

      _response = ApiResponse.loading();
      debugPrint("Sending data: $_response");
      notifyListeners();

      final result  = await repository.UserTraining(userId, trainingData);
      debugPrint("Sending data: $result");

      _response = ApiResponse.completed(result);
    }
    catch (e) {
      debugPrint(" uploadUserTraining ViewModel Error: ${e.toString()}");
      _response = ApiResponse.error("WRONG DATA");
    }
    notifyListeners();

  }

  Future<void> uploadWorkexperience (String userId , List<Map<String, dynamic>> workexperienceData) async {
    try{
    debugPrint("Sending user id: $userId");

    _response = ApiResponse.loading();
    debugPrint("Sending data: $_response");
    notifyListeners();

    final result = await repository.Workexperience(userId, workexperienceData);
    debugPrint("Sending data: $result");
    _response = ApiResponse.completed(result);
    }
    catch (e) {
      debugPrint(" uploadUserTraining ViewModel Error: ${e.toString()}");
      _response = ApiResponse.error("WRONG DATA");
    }
    notifyListeners();

  }


  Future<void> uploadUserConstraints (String userId , List<Map<String, dynamic>> userconstraintData) async {
    try{
      debugPrint("Sending user id: $userId");

      _response = ApiResponse.loading();
      debugPrint("Sending data: $_response");
      notifyListeners();
      
      final result = await repository.UserConstraints(userId, userconstraintData);
      debugPrint("Sending data: $result");
      _response = ApiResponse.completed(result);
    }
    catch (e) {
      debugPrint(" uploadUserTraining ViewModel Error: ${e.toString()}");
      _response = ApiResponse.error("WRONG DATA");
    }
    notifyListeners();
  }



  Future<void> uploadEducationLevel (String userId , List<Map<String, dynamic>> EducationData) async {
    try{
      debugPrint("Sending user id: $userId");

      _response = ApiResponse.loading();
      debugPrint("Sending data: $_response");
      notifyListeners();

      final result = await repository.EducationLevel(userId, EducationData);
      debugPrint("Sending data: $result");
      _response = ApiResponse.completed(result);
    }
    catch (e) {
      debugPrint(" uploadUserTraining ViewModel Error: ${e.toString()}");
      _response = ApiResponse.error("WRONG DATA");
    }
    notifyListeners();
  }

}