import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:portfolio/app/splash/splash_binding.dart';
import 'package:portfolio/app/splash/splash_view.dart';
import 'package:portfolio/helpers/app_colors.dart';
import 'package:portfolio/helpers/app_const.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:portfolio/routes/pages.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(devicePixelRatio: 1.0, textScaler: TextScaler.linear(1.0)),
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: GetMaterialApp(
          title: AppConst.appName,
          debugShowCheckedModeBanner: false,
          initialBinding: SplashBinding(),
          home: SplashView(),
          getPages: AppPages.pages,
          themeMode: ThemeMode.system,
          theme: ThemeData(
            brightness: Brightness.light,
            primarySwatch: appThemeColor,
            scaffoldBackgroundColor: Colors.white,
            dividerColor: AppColors.txtBlack,
            appBarTheme: AppBarTheme(
              systemOverlayStyle: SystemUiOverlayStyle.dark,
            ),
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            dividerColor: Colors.white,
            primarySwatch: appThemeColor,
            scaffoldBackgroundColor: AppColors.txtBlack,
            canvasColor: AppColors.txtBlack,
          ),
          builder: (context, child) {
            final brightness = MediaQuery.of(context).platformBrightness;
            SystemChrome.setSystemUIOverlayStyle(
              brightness == Brightness.dark
                  ? SystemUiOverlayStyle.light
                  : SystemUiOverlayStyle.dark,
            );
            return child!;
          },
        ),
      ),
    );
  }
}
