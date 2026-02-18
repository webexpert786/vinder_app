import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../app_constants/app_colors.dart';
import '../app_constants/app_images.dart';
import 'app_routes/app_routes.dart';
import 'app_utils/shared_preference/preference_key_values.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>{
  String? dealerId;
  @override
  void initState() {
    getData();
    super.initState();
  }
  getData() async {
    Timer(const Duration(seconds: 2), () async {
      SharedPreferences preferences = await SharedPreferences.getInstance();
      dealerId = preferences.getString(PreferencesValue.dealerId);
      if(dealerId!=null && dealerId!.isNotEmpty){
        Navigator.pushNamedAndRemoveUntil(
          context,
          RouteNames.customTabScreen,
              (route) => false,
        );
      }else{
        Navigator.pushNamedAndRemoveUntil(context, RouteNames.scannerScreen, (route) => false);
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: Center(
          child: Image.asset(
            AppImages().pngImages.appLogo,
            width:270,
            height:270,
            fit: BoxFit.contain
          )),
    );
  }

}
