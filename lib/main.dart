import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/repositories/code_pin/code_pin_repository_impl.dart';
import 'package:sabeel/repositories/profiling/profiling_repository_impl.dart';
import 'package:sabeel/routes/route_manager.dart';
import 'package:sabeel/view_models/code_pin/code_pin_view_model.dart';
import 'package:sabeel/view_models/profiling/profiling_view_model.dart';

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

class MyApp extends StatelessWidget {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      initialRoute: AppRouter.splash,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
