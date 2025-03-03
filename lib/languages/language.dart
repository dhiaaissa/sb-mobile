import 'package:flutter/cupertino.dart';

abstract class Languages {
  static Languages? of(BuildContext context) {
    return Localizations.of<Languages>(context, Languages);
  }


  String get pointsText;
  String get registerDailyText;
  String get getPointsText;
  String get happyText;
  String get sadText;
  String get neutralText;
  String get markdayText;
  String get finishMissionsText;
  String get finishOneMissionText;




}
