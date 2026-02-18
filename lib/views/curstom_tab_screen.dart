import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vinder_carlising_app/views/search_section/search_screen.dart';
import 'package:vinder_carlising_app/views/shortlist_section/shortlist_screen.dart';
import '../app_constants/app_colors.dart';
import '../app_constants/app_images.dart';
import '../app_constants/app_sizes.dart';
import '../app_constants/app_strings.dart';
import '../app_constants/app_theme_styles.dart';
import '../provider/dashboard_provider.dart';
import 'compare_section/compare_screen.dart';
import 'home_section/home_screen.dart';
import 'match_section/match_screen.dart';


class CustomTabScreen extends StatefulWidget {
  int? selectedIndexValue;
  CustomTabScreen({super.key,this.selectedIndexValue});

  @override
  State<CustomTabScreen> createState() => _CustomTabScreenState();
}

class _CustomTabScreenState extends State<CustomTabScreen>{
  int selectedIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void onItemTapped(int index) {
    selectedIndex = index;
    setState(() {});
  }
  @override
  void initState() {
    if (widget.selectedIndexValue != null) {
      selectedIndex = widget.selectedIndexValue!;
    }
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<DashboardProvider>(
        create: (_) =>
            DashboardProvider.initial(buildContext: context, from: "customTabScreen"),
        child: Consumer<DashboardProvider>(builder: (context, dashboardProvider, child) {
          return Scaffold(
            backgroundColor: AppColors.blackColor,
            key: _scaffoldKey,
            body: [
              HomeScreen(),
              FindYourCarScreen(),
              ShortlistScreen(),
              CompareCarsScreen(),
              MatchScreen(),
            ][selectedIndex],
            bottomNavigationBar:
            Theme(
              data: Theme.of(context).copyWith(
                  splashColor: Colors.transparent
              ),
              child:BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                backgroundColor: AppColors.darkGrayColor,
                selectedLabelStyle: AppThemeStyles.whiteMedium14,
                unselectedLabelStyle: AppThemeStyles.whiteMedium14,
                items:<BottomNavigationBarItem>[
                  BottomNavigationBarItem(
                      icon:Image.asset(AppImages().pngImages.homeIcon,height: AppSizes.thirty,width: AppSizes.thirty,color:  AppColors.whiteColor.withOpacity(0.5),),
                      activeIcon: Image.asset(AppImages().pngImages.homeIcon,height: AppSizes.thirty,width: AppSizes.thirty,color: AppColors.whiteColor),
                      label:AppStrings.home
                  ),
                  BottomNavigationBarItem(
                      icon: Image.asset(AppImages().pngImages.searchIcon,height: AppSizes.thirty,width: AppSizes.thirty,color: AppColors.whiteColor.withOpacity(0.5),),
                      activeIcon:  Image.asset(AppImages().pngImages.searchIcon,height: AppSizes.thirty,width: AppSizes.thirty,color: AppColors.whiteColor),
                      label:AppStrings.search
                  ),
                  BottomNavigationBarItem(
                      icon: Image.asset(
                        AppImages().pngImages.shortListIcon,
                        height: AppSizes.thirty,
                        width: AppSizes.thirty,
                        color:  AppColors.whiteColor.withOpacity(0.5),
                      ),
                      activeIcon: Image.asset(
                          AppImages().pngImages.shortListIcon,
                          height: AppSizes.thirty,
                          width: AppSizes.thirty,
                          color: AppColors.whiteColor
                      ),
                      label:"Shortlist"
                  ),
                  BottomNavigationBarItem(
                      icon: Image.asset(
                        AppImages().pngImages.comparisonIcon,
                        height: AppSizes.thirty,
                        width: AppSizes.thirty,
                        color: AppColors.whiteColor.withOpacity(0.5),
                      ),
                      activeIcon: Image.asset(
                          AppImages().pngImages.comparisonIcon,
                          height: AppSizes.thirty,
                          width: AppSizes.thirty,
                          color: AppColors.whiteColor
                      ),
                      label:"Comparison"
                  ),
                  BottomNavigationBarItem(
                      icon: Image.asset(
                        AppImages().pngImages.matchesIcon,
                        height: AppSizes.thirty,
                        width: AppSizes.thirty,
                        color: AppColors.whiteColor.withOpacity(0.5),
                      ),
                      activeIcon: Image.asset(
                          AppImages().pngImages.matchesIcon,
                          height: AppSizes.thirty,
                          width: AppSizes.thirty,
                          color: AppColors.whiteColor
                      ),
                      label:"Matches"
                  ),
                ],
                currentIndex: selectedIndex,
                onTap: onItemTapped,
                selectedItemColor: AppColors.whiteColor,
                unselectedItemColor: AppColors.whiteColor.withOpacity(0.5),
                elevation: 10,
              ),
            ),
          );
        }));

  }

  Widget drawerItem(IconData icon, String title,VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration:BoxDecoration(
          color: AppColors.lightSky,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Icon(icon, size: 25),
            const SizedBox(width: 14),
            Text(title, style: AppThemeStyles.blackSemiBold18),
          ],
        ),
      ),
    );
  }

}

