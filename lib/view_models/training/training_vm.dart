import 'package:flutter/cupertino.dart';
import 'package:sabeel/repositories/training_repo/training_repo.dart';
import 'package:sabeel/repositories/training_repo/training_repo_imp.dart';

class TrainingVM extends ChangeNotifier {

  late TrainingRepo trainingRepo;

  TrainingVM({required this.trainingRepo});

}