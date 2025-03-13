import 'package:flutter/material.dart';
import 'package:sabeel/data/remote/ApiResponse.dart';
import 'package:sabeel/repositories/profiling_repo/profiling_repository.dart';

class ProfilingViewModel extends ChangeNotifier {
  final ProfilingRepository repository;
  ProfilingViewModel(this.repository);
  ApiResponse<dynamic> _response = ApiResponse.loading();
  ApiResponse<dynamic> get response => _response;

  Future <void> uploadUserTraining (String userId , Map<String, dynamic> trainingData) async{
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

  Future<void> uploadWorkexperience (String userId , Map<String, dynamic> workexperienceData) async {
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


  Future<void> uploadUserConstraints (String userId , Map<String, dynamic> userconstraintData) async {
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


//done
  Future<void> uploadEducationLevel (String userId , Map<String, dynamic> EducationData) async {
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

//done
  Future<void> fetchEducationData(String userId) async {
    try {
      debugPrint("Fetching  data for user: $userId");

      _response = ApiResponse.loading();
      notifyListeners();

      final result = await repository.GetEducationLevel(userId);
      debugPrint("Fetched data: $result");

      _response = ApiResponse.completed(result);
    } catch (e) {
      debugPrint("fetchEducationData Error: ${e.toString()}");
      _response = ApiResponse.error("Failed to fetch data Education");
    }
    notifyListeners();
  }

  Future<void> fetchUserConstraints(String userId) async {
    try {
      debugPrint("Fetching education data for user: $userId");

      _response = ApiResponse.loading();
      notifyListeners();

      final result = await repository.GetUserConstraints(userId);
      debugPrint("Fetched data: $result");

      _response = ApiResponse.completed(result);
    } catch (e) {
      debugPrint("fetchEducationData Error: ${e.toString()}");
      _response = ApiResponse.error("Failed to fetch data User Constraint");
    }
    notifyListeners();
  }

  Future<void> fetchWorkexperience(String userId) async {
    try {
      debugPrint("Fetching  data for user: $userId");
      _response = ApiResponse.loading();
      notifyListeners();

      final result = await repository.GetWorkexperience(userId);
      debugPrint("Fetched data: $result");

      _response = ApiResponse.completed(result);
    } catch (e) {
      debugPrint("fetchEducationData Error: ${e.toString()}");
      _response = ApiResponse.error("Failed to fetch data Work experience");
    }
    notifyListeners();
  }


  Future <void> fetchUserTraining (String userId) async {
    try{
      debugPrint("Fetching  data for user: $userId");
      _response = ApiResponse.loading();
      notifyListeners();
      final result = await repository.GetUserTraining(userId);
      _response = ApiResponse.completed(result);
      debugPrint("Fetched data: $result");
    }catch(e)
    {
      debugPrint("fetchEducationData Error: ${e.toString()}");
      _response = ApiResponse.error("Failed to fetch user trainnig");
    }
  }



}