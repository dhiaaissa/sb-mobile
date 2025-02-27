import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/repositories/code_pin/code_pin_repository_impl.dart';
import 'package:sabeel/repositories/profiling/profiling_repository_impl.dart';
import 'package:sabeel/routes/route_manager.dart';
import 'package:sabeel/view_models/code_pin/code_pin_view_model.dart';
import 'package:sabeel/view_models/profiling/profiling_view_model.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'data/local/shared_preferences.dart';
import 'languages/appLocalizationDelegate.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CodePinViewModel(CodePinRepositoryImpl())),
        ChangeNotifierProvider(create: (_) => ProfilingViewModel(ProfilingImpl())),

      ],
      child: const MyApp(),
    ),
  );
}
class MyApp extends StatefulWidget {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static void setLocale(BuildContext context, Locale newLocale) {
    var state = context.findAncestorStateOfType<MyAppState>();
    state!.setLocale(newLocale);
  }

  const MyApp({Key? key}) : super(key: key);
  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {

  Locale? _locale;

  // Function to change locale
  void setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  void didChangeDependencies() async {
    GlobalPreferences().getLocale().then((locale) {
      setState(() {
        _locale = locale;
      });
    });
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: MyApp.navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      supportedLocales: const [
        Locale('en', ''), // English
        Locale('fr', ''),  // French
        Locale("ar"), //arabic
      ],
      localizationsDelegates: const [
        AppLocalizationsDelegate(), // Custom localization delegate
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      localeResolutionCallback: (locale, supportedLocales) {
        for (var supportedLocale in supportedLocales) {
          if (supportedLocale.languageCode == locale?.languageCode &&
              supportedLocale.countryCode == locale?.countryCode) {
            return supportedLocale;
          }
        }
        return supportedLocales.first;
      },
      initialRoute: AppRouter.splash,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
