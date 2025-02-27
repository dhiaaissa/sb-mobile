import 'package:flutter/cupertino.dart';

abstract class Languages {
  static Languages? of(BuildContext context) {
    return Localizations.of<Languages>(context, Languages);
  }

  //TODO variable names here

// example :@override
//   String get emptyFieldText => "Empty Field";



}
