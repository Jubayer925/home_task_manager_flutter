
import 'dart:io';
import 'package:alexavierhar_flutter/features/auth/presentation/screens/property_info_screen.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/app_routes/app_routes.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'di_container.dart' as di;
import 'features/splash/presentation/screen/splash_screen.dart';
import 'firebase_options.dart';

import 'package:alexavierhar_flutter/util/helper/notification_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  // Initialize notification service singleton
  await NotificationService().initNotification();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: AppColors.backGroundColor,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );

  await di.init();
  Purchases.setLogLevel(LogLevel.debug); // Debug logs enable
  if (Platform.isIOS) {
    await Purchases.configure(
      PurchasesConfiguration("appl_JWsqnTIItpnnFnUSohSvGXDavyL"),
    );
  } else if (Platform.isAndroid) {
    await Purchases.configure(
      PurchasesConfiguration("goog_EFLpmPodVyFXCllOPKQHjbvnBUH"),
    );
  }

  runApp(const MyApp());
}

//
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          localizationsDelegates: [
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            FlutterQuillLocalizations.delegate,
          ],
          title: 'Household',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),


         initialRoute: SplashScreen.routeName,
          getPages: AppRoutes.appRoutes,
        );
      },
    );
  }
}
