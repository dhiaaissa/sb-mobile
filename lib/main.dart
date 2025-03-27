import 'dart:ui';

import 'package:dio/dio.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/auth_remote_data_source.dart';
import 'package:sabeel/repositories/auth_repo/auth_repository_impl.dart';
import 'package:sabeel/repositories/code_pin_repo/code_pin_repository_impl.dart';
import 'package:sabeel/repositories/directories_repo/directory_repository_impl.dart';
import 'package:sabeel/repositories/financial_support_repo/fianancial_support_repository_impl.dart';
import 'package:sabeel/repositories/job_offer_repo/job_offer_imp.dart';
import 'package:sabeel/repositories/profiling_repo/profiling_repository_impl.dart';
import 'package:sabeel/repositories/psychological_support_repo/psychological_support_repository_impl.dart';
import 'package:sabeel/repositories/social_support_repo/social_support_repository.dart';
import 'package:sabeel/repositories/social_support_repo/social_support_repository_impl.dart';
import 'package:sabeel/repositories/survey/survey_repo_imp.dart';
import 'package:sabeel/repositories/training_repo/training_repo_imp.dart';
import 'package:sabeel/repositories/user_repo/user_repository.dart';
import 'package:sabeel/routes/route_manager.dart';
import 'package:sabeel/view_models/auth/auth_view_model.dart';
import 'package:sabeel/view_models/code_pin/code_pin_view_model.dart';
import 'package:sabeel/view_models/directories/directories_vm.dart';
import 'package:sabeel/view_models/financial_support/financial_support_vm.dart';
import 'package:sabeel/view_models/jobOffers/job_offer_vm.dart';
import 'package:sabeel/view_models/profiling/profiling_view_model.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:sabeel/view_models/psychological_support/psychological_support_vm.dart';
import 'package:sabeel/view_models/social_support/social_support_vm.dart';
import 'package:sabeel/view_models/survey/survey_vm.dart';
import 'package:sabeel/view_models/training/training_vm.dart';
import 'package:sabeel/view_models/user/user_view_model.dart';
import 'package:sabeel/views/splash_screen/splash_screen.dart';
import 'firebase_options.dart';
import 'languages/appLocalizationDelegate.dart';
import 'package:firebase_core/firebase_core.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize GlobalPreferences
  await GlobalPreferences().init();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };
  // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
  // Load environment variables
  await dotenv.load(fileName: ".env");

  final dio = Dio();
  final authRemote = AuthRemoteDataSource(dio);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
            create: (_) => CodePinViewModel(CodePinRepositoryImpl())),
        ChangeNotifierProvider(
            create: (_) => ProfilingViewModel(ProfilingImpl())),
        ChangeNotifierProvider(
            create: (_) => TrainingVM(trainingRepo: TrainingRepoIMP())),
        ChangeNotifierProvider(
            create: (_) => JobOfferVM(jobOfferRepo: JobOfferIMP())),
        ChangeNotifierProvider(
            create: (_) => SurveyVM(surveyRepo: SurveyRepoIMP())),
        ChangeNotifierProvider(
            create: (_) => UserViewModel(UserRepositoryImpl())),
        ChangeNotifierProvider(
            create: (_) => AuthViewModel(
                authRepository: AuthRepositoryImpl(remote: authRemote))),
        ChangeNotifierProvider(
          create: (_) => SocialSupportViewModel(SocialSupportRepositoryImpl()),
        ),
        ChangeNotifierProvider(
          create: (_) => FinancialSupportViewModel(FinaSupportReposotoryImpl()),
        ),
        ChangeNotifierProvider(
          create: (_) => PsychologicalSupportViewModel(
              PsychologicalSupportRepositoryImp()),
        ),
        ChangeNotifierProvider(
          create: (_) => DirectoryViewModel(DirectoryRepositoryImpl()),
        ),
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
  void didChangeDependencies() {
    GlobalPreferences().getLocale().then((locale) {
      setState(() {
        _locale = locale;
      });
    });
    super.didChangeDependencies();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: MyApp.navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      supportedLocales: const [
        Locale('en', ''), // English
        Locale('fr', ''), // French
        Locale("ar"), // Arabic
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
      home: SplashScreen(),
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
