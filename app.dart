import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_store/utils/constants/colors.dart';
import 'package:my_store/utils/theme/theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  GetMaterialApp(
      themeMode: ThemeMode.system, //Makes the app's appearance follow your device's system settings (automatically light or dark).
      theme: TAppTheme.LightTheme,//Specifies the LightTheme theme for the application from the TAppTheme class.
      darkTheme: TAppTheme.darkTheme,//Specifies the DarkTheme theme for the application from the TAppTheme class.
      home: const Scaffold(
        backgroundColor: TColors.primary,
        body: Center(child: CircularProgressIndicator(color: Colors.white,),),
      ),
    );
  }
}
