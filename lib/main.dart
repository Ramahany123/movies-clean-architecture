import 'package:clean_architecture/core/config/app_config.dart';
import 'package:clean_architecture/core/routes/router_generation_config.dart';
import 'package:clean_architecture/core/styles/theme_data.dart';
import 'package:clean_architecture/core/utils/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final config = AppConfig.fromEnvironment();
  if (!config.hasTmdbReadToken) {
    runApp(
      const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'Missing TMDB_READ_TOKEN. Copy config/example.json to '
                'config/local.json, add your TMDB API Read Access Token, '
                'then restart with:\n\n'
                'fvm flutter run --dart-define-from-file=config/local.json',
              ),
            ),
          ),
        ),
      ),
    );
    return;
  }

  await setupServiceLocator(tmdbReadToken: config.tmdbReadToken);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Entertainment',
          theme: AppTheme.darkTheme,
          routerConfig: RouterGenerationConfig.goRouter,
        );
      },
    );
  }
}
