import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/data/local/auth_local_data_source.dart';
import 'package:sabeel/data/remote/auth_remote_data_source.dart';
import 'package:sabeel/repositories/auth_repo/auth_repository_impl.dart';
import 'package:sabeel/repositories/code_pin_repo/code_pin_repository_impl.dart';
import 'package:sabeel/repositories/job_offer_repo/job_offer_imp.dart';
import 'package:sabeel/repositories/job_offer_repo/job_offer_repo.dart';
import 'package:sabeel/repositories/profiling_repo/profiling_repository_impl.dart';
import 'package:sabeel/repositories/training_repo/training_repo_imp.dart';
import 'package:sabeel/routes/route_manager.dart';
import 'package:sabeel/view_models/auth/auth_view_model.dart';
import 'package:sabeel/view_models/code_pin/code_pin_view_model.dart';
import 'package:sabeel/view_models/jobOffers/job_offer_vm.dart';
import 'package:sabeel/view_models/profiling/profiling_view_model.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:sabeel/view_models/training/training_vm.dart';

import 'data/local/shared_preferences.dart';
import 'languages/appLocalizationDelegate.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GlobalPreferences().init();
  await dotenv.load(fileName: ".env");
  final dio = Dio();
  final authRemote = AuthRemoteDataSource(dio);
  final authLocal = AuthLocalDataSource();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CodePinViewModel(CodePinRepositoryImpl())),
        ChangeNotifierProvider(create: (_) => ProfilingViewModel(ProfilingImpl())),
        ChangeNotifierProvider(create: (_) => TrainingVM(trainingRepo: TrainingRepoIMP())),
        ChangeNotifierProvider(create: (_) => JobOfferVM(jobOfferRepo: JobOfferIMP())),
        ChangeNotifierProvider(create: (_) => AuthViewModel(authRepository: AuthRepositoryImpl(remote: authRemote, local: authLocal))),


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
