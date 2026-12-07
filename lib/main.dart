
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';

import 'constants/app_routes.dart';
import 'controller/auth_controller.dart';
import 'utils/app_models.dart';

import 'home_screen.dart';
import 'dashboard_screen.dart';
import 'login_screen.dart';
import 'signup_screen.dart';
import 'splash_screen.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // AppModel appModel = Get.put(
  //   AppModel(),
  //   permanent: true,
  // );

 // await appModel.initPref();

  Get.put(AuthController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      themeMode: ThemeMode.light,

      initialRoute: AppRoutes.splashRoute,

      getPages: [

        GetPage(
          name: AppRoutes.splashRoute,
          page: () => SplashScreen(),
          transition: Transition.fadeIn,
        ),

        GetPage(
          name: AppRoutes.loginRoute,
          page: () => LoginScreen(),
          transition: Transition.fadeIn,
        ),

        GetPage(
          name: AppRoutes.registerRoute,
          page: () => SignupScreen(),
          transition: Transition.rightToLeft,
        ),

        // GetPage(
        //   name: AppRoutes.bottomNavRoute,
        //   page: () {
        //     final argument = Get.arguments;
        //     return DashboardScreen(
        //       user: argument['user'],
        //     );
        //   },
        //   transition: Transition.fadeIn,
        // ),

      ],
    );
  }
}
