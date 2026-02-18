import 'package:flutter/material.dart';
import '../../app_constants/app_colors.dart';
import '../../app_constants/app_sizes.dart';
import '../../app_constants/app_theme_styles.dart';


class PlanCard extends StatelessWidget {
  final String title;
  final String description;
  final String icon;
  final String buttonText;
  final List<String> features;
  VoidCallback onTap;

   PlanCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.buttonText,
    required this.features,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            // BoxShadow(
            //   color: Colors.white.withOpacity(0.08),
            //   blurRadius: 25,
            //   spreadRadius: 5,
            // ),
            BoxShadow(
              color: Colors.black.withOpacity(0.8),
              blurRadius: 30,
              spreadRadius: -10
            ),
          ],
          border: Border.all(
            color: Colors.white.withOpacity(0.15),
            width: 1
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: AppSizes.ten),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.white.withOpacity(0.1),
                  child: Image.asset(
                     icon,
                    height: AppSizes.forty,
                    width: AppSizes.forty,
                    color: AppColors.whiteColor
                  ),
                  // child: Icon(icon, color: Colors.white, size: 35),
                ),
                 SizedBox(height: AppSizes.twenty),
                Text(
                  title,
                  style: AppThemeStyles.skyBold24
                ),
                const SizedBox(height: 10),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: AppThemeStyles.whiteMedium14
                ),
                const SizedBox(height: 25),
                ...features.map(
                      (feature) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                         Icon(
                          Icons.check_circle_outline_outlined,
                          color: AppColors.darkSkyColor,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            feature,
                            style: AppThemeStyles.whiteMedium16
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSizes.forty),
            SizedBox(
              width: double.infinity,
              height: AppSizes.fifty,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                onPressed: onTap,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      buttonText,
                      style:AppThemeStyles.blackSemiBold18
                    ),
                     SizedBox(width: AppSizes.ten),
                     Icon(Icons.arrow_forward_outlined,size: AppSizes.twentyFive,color: AppColors.blackColor),
                  ],
                ),
              ),
            ),
            SizedBox(height: AppSizes.ten)
          ],
        ),
      ),
    );
  }
}

