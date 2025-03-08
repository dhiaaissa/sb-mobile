import 'package:flutter/cupertino.dart';
import 'package:sabeel/repositories/job_offer_repo/job_offer_repo.dart';

class JobOfferVM extends ChangeNotifier {

  late JobOfferRepo jobOfferRepo;

  JobOfferVM({required this.jobOfferRepo});

}