import 'package:flutter/material.dart';
import 'package:vinder_carlising_app/app_constants/app_colors.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:vinder_carlising_app/views/welcome_section/plan_card.dart';

import '../../app_constants/app_images.dart';
import '../../app_constants/app_sizes.dart';
import '../../app_constants/app_theme_styles.dart';
import '../../app_routes/app_routes.dart';



class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  int current = 0;
  final List<Map<String, dynamic>> plans = [
    {
      "title": "KNOW I WANT",
      "description":
      "Search Using Natural Language And Filter By Your Specific Requirement",
      "icon": AppImages().pngImages.image4,
      "button": "Start Searching",
      "features": [
        "Natural language search",
        "Browse & swipe through result",
        "Select mandatory features",
        "Compare prices & details",
        "Shortlist & contact dealers"
      ],
    },
    {
      "title": "MATCH ME",
      "description":
      "Take Our AI-Power Quiz To Get Personalized Vehicle Recommendation",
      "icon": AppImages().pngImages.image6,
      "button": "Take The Quiz",
      "features": [
        "Take personality quiz",
        "AI algorithm processing",
        "Swipe & view curated matches",
        "View AI-generated reports",
        "Shortlist & contact dealers",
      ],
    },
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body:Padding(
        padding:AppSizes.padding20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("WELCOME TO\nENVISION MOTORS",style: AppThemeStyles.whiteBold24,textAlign: TextAlign.center),
            SizedBox(height: AppSizes.five),
            Text("Choose your path to discover your perfect vehicle",style: AppThemeStyles.whiteMedium14,textAlign: TextAlign.center),
            SizedBox(height: AppSizes.twentyFive),
            SizedBox(
              width: double.infinity,
              child: Column(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.65,
                    child: CarouselSlider(
                      items: plans.asMap().entries.map((entry) {
                        final index = entry.key;
                        final plan = entry.value;
                        final bool isActive = index == current;
                        return AnimatedScale(
                          duration: const Duration(milliseconds: 350),
                          scale: isActive ? 1.0 : 0.93,
                          curve: Curves.easeOut,
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 350),
                            opacity: isActive ? 1.0 : 0.55,
                            child: PlanCard(
                              title: plan["title"],
                              description: plan["description"],
                              icon: plan["icon"],
                              buttonText: plan["button"],
                              features: List<String>.from(plan["features"]),
                              onTap: () {
                                if (current == 0) {
                                  Navigator.pushNamedAndRemoveUntil(
                                    context,
                                    RouteNames.customTabScreen,
                                        (route) => false,
                                  );
                                } else {
                                  Navigator.pushNamed(context, RouteNames.questionScreen);
                                }
                              },
                            ),
                          ),
                        );
                      }).toList(),
                      // items: plans.map((plan) {
                      //   return PlanCard(
                      //     title: plan["title"],
                      //     description: plan["description"],
                      //     icon: plan["icon"],
                      //     buttonText: plan["button"],
                      //     features: List<String>.from(plan["features"]),
                      //     onTap: () {
                      //       if(current==0){
                      //         Navigator.pushNamedAndRemoveUntil(context, RouteNames.customTabScreen,(route)=>false);
                      //       }else{
                      //         Navigator.pushNamed(context, RouteNames.questionScreen);
                      //       }
                      //     },
                      //   );
                      // }).toList(),
                      options:CarouselOptions(
                        height: MediaQuery.of(context).size.height * 0.65,
                        viewportFraction: 0.9,
                        enlargeCenterPage: false,
                        enableInfiniteScroll: false,
                        onPageChanged: (index, reason) {
                          setState(() => current = index);
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: AppSizes.twenty),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(plans.length, (index) {
                      return Container(
                        width: current == index ? 35 : 10,
                        height: 10,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: current == index
                              ? AppColors.darkSkyColor
                              : Colors.white30,
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
