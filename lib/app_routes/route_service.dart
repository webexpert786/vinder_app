import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:vinder_carlising_app/views/qr_scanner_screen.dart';
import '../splash_screen.dart';
import '../views/compare_section/compare_match_screen.dart';
import '../views/curstom_tab_screen.dart';
import '../views/home_section/car_detail_screen.dart';
import '../views/questions_section/question_screen.dart';
import '../views/search_section/search_car_listing_screen.dart';
import '../views/welcome_section/welcome_screen.dart';
import 'app_routes.dart';

class RouterService {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.scannerScreen:
        return PageTransition(type: PageTransitionType.fade,child:const QrScannerScreen());
      case RouteNames.welcomeScreen:
        return PageTransition(type: PageTransitionType.fade,child:const WelcomeScreen());
      case RouteNames.customTabScreen:
        return PageTransition(type: PageTransitionType.fade,child: CustomTabScreen());
      case RouteNames.questionScreen:
        return PageTransition(type: PageTransitionType.fade,child: QuestionScreen());
      case RouteNames.searchCarListingScreen:
        return PageTransition(type: PageTransitionType.fade,child: SearchCarListingScreen(searchStock: settings.arguments));
      case RouteNames.carDetailScreen:
        return PageTransition(type: PageTransitionType.fade,child: CarDetailScreen(carData: settings.arguments));
      case RouteNames.compareMatchScreen:
        return PageTransition(type: PageTransitionType.fade,child: CompareMatchScreen(stockData: settings.arguments));
      default:
        return PageTransition(type: PageTransitionType.fade,child: const SplashScreen());
    }
  }
}