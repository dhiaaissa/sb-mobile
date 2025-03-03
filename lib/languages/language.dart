import 'package:flutter/cupertino.dart';

abstract class Languages {
  static Languages? of(BuildContext context) {
    return Localizations.of<Languages>(context, Languages);
  }

  //TODO variable names here

  String get bonjourText;
  String get Yes;
  String get No;
  String get TrainingtitleText1;
  String get TraininghintText1;
  String get TraininghintText2;
  String get TrainingtitleText2;
  String get TrainingtitleText3;
  String get TrainingtitleText4;





}
