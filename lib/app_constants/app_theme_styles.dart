import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_fonts.dart';

class AppThemeStyles {
  static late MediaQueryData query;

  static init(BuildContext context) {
    query = MediaQuery.of(context);
  }

  //10
  static TextStyle whiteMedium10 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.010,
    color: AppColors.whiteColor,
  );
  //12
  static TextStyle whiteMedium12 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.012,
    color: AppColors.whiteColor,
  );
  static TextStyle greyMedium12 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.012,
    color: AppColors.greyColor,
  );
  //14
  static TextStyle darkGreenPoppinsMedium14 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.014,
    color: AppColors.darkGreenColor,
  );
  static TextStyle redPoppinsMedium14 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.014,
    color:AppColors.orangeDarkColor2
  );
  static TextStyle orangePoppinsMedium14 = TextStyle(
      fontFamily: AppFonts.appMontserratMediumFontFamily,
      fontSize: query.size.height * 0.014,
      color:AppColors.orangeColor
  );
  static TextStyle blackPoppinsMedium14 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.014,
    color: AppColors.blackColor,
  );
  static TextStyle blackMedium14 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.014,
    color: AppColors.blackColor,
  );
  static TextStyle whiteMedium14 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.014,
    color: AppColors.whiteColor,
  );
  static TextStyle blackRegular14 = TextStyle(
    fontFamily: AppFonts.appMontserratRegularFontFamily,
    fontSize: query.size.height * 0.014,
    color: AppColors.blackColor,
  );
  static TextStyle whiteRegular14 = TextStyle(
    fontFamily: AppFonts.appMontserratRegularFontFamily,
    fontSize: query.size.height * 0.014,
    color: AppColors.whiteColor,
  );
  static TextStyle greyMedium14 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.014,
    color: AppColors.greyColor,
  );
  static TextStyle whiteSemiBold14 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.014,
    color: AppColors.whiteColor,
  );
  static TextStyle blackPoppinsRegular14 = TextStyle(
    fontFamily: AppFonts.appMontserratRegularFontFamily,
    fontSize: query.size.height * 0.014,
    color: AppColors.blackColor,
  );
  static TextStyle whitePoppinsRegular14 = TextStyle(
    fontFamily: AppFonts.appMontserratRegularFontFamily,
    fontSize: query.size.height * 0.014,
    color: AppColors.whiteColor,
  );
  static TextStyle blueSemiBold14 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.014,
    color: AppColors.primaryColor,
  );
  static TextStyle blackPoppinsSemiBold14 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.014,
    color: AppColors.blackColor,
  );

  static TextStyle blackMedium15 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.015,
    color: AppColors.blackColor,
  );
  //16

  static TextStyle blackMedium16 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.blackColor,
  );
  static TextStyle blueMedium16 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.primaryColor,
  );
  static TextStyle blackSemiBold16 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.blackColor,
  );
  static TextStyle greenMedium16 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.greenColor,
  );
  static TextStyle greyMedium16 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.greyColor,
  );
  static TextStyle orange1Medium16 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.orangeColor1,
  );
  static TextStyle blackRegular16 = TextStyle(
    fontFamily: AppFonts.appMontserratRegularFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.blackColor,
  );
  static TextStyle darkBlueRegular16WithUnderLine = TextStyle(
    fontFamily: AppFonts.appMontserratRegularFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.darkBlueColor1,
    decoration: TextDecoration.underline,

  );
  static TextStyle darkBlueRegular16 = TextStyle(
    fontFamily: AppFonts.appMontserratRegularFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.darkBlueColor1
  );
  static TextStyle darkBlueRegular16WithUnderLine1 = TextStyle(
    fontFamily: AppFonts.appMontserratRegularFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.darkBlueColor1,
    decoration: TextDecoration.underline,
    decorationColor: AppColors.darkBlueColor1,
    decorationThickness: 1.5,
  );
  static TextStyle blackMediumUnderline16 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.blackColor,
    decoration: TextDecoration.underline,
  );
  static TextStyle darkBlueMediumUnderline16 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.primaryColor,
    decoration: TextDecoration.underline,
  );
  static TextStyle whiteMedium16 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.whiteColor,
  );
  static TextStyle white500Medium16 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.whiteColor.withOpacity(0.5),
  );
  static TextStyle redMedium16 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.redColor,
  );
  static TextStyle greenSemiBold16 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.greenColor,
  );
  static TextStyle whiteSemiBold16 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.whiteColor,
  );
  static TextStyle whiteRegular16 = TextStyle(
    fontFamily: AppFonts.appMontserratRegularFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.whiteColor,
  );
  static TextStyle lightSkyRegular16 = TextStyle(
    fontFamily: AppFonts.appMontserratRegularFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.lightSky,
  );

  static TextStyle blackPoppinsRegular16 = TextStyle(
    fontFamily: AppFonts.appMontserratRegularFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.blackColor,
  );
  static TextStyle whitePoppinsRegular16 = TextStyle(
    fontFamily: AppFonts.appMontserratRegularFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.whiteColor,
  );
  static TextStyle blueSemiBold16 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.primaryColor,
  );

  static TextStyle blackPoppinsSemiBold16 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.blackColor,
  );

  //18
  static TextStyle darkGreenPoppinsMedium18 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.darkGreenColor,
  );
  static TextStyle redPoppinsMedium18 = TextStyle(
      fontFamily: AppFonts.appMontserratMediumFontFamily,
      fontSize: query.size.height * 0.018,
      color:AppColors.orangeDarkColor2
  );
  static TextStyle orangePoppinsMedium18 = TextStyle(
      fontFamily: AppFonts.appMontserratMediumFontFamily,
      fontSize: query.size.height * 0.018,
      color:AppColors.orangeColor
  );
  static TextStyle blackPoppinsMedium18 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.blackColor,
  );
  static TextStyle darkGreenPoppinsSemiBold18 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.darkGreenColor,
  );
  static TextStyle blueMedium18 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.primaryColor,
  );
  static TextStyle blueSemiBold18 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.primaryColor,
  );
  static TextStyle blackMedium18 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.blackColor,
  );
  static TextStyle blackRegular18 = TextStyle(
    fontFamily: AppFonts.appMontserratRegularFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.blackColor,
  );
  static TextStyle whiteRegular18 = TextStyle(
    fontFamily: AppFonts.appMontserratRegularFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.whiteColor,
  );
  static TextStyle whiteMedium18 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.whiteColor,
  );
  static TextStyle lightYellowMedium18 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.lightYellow,
  );
  static TextStyle blackSemiBold18 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.blackColor,
  );
  static TextStyle black05SemiBold18 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.blackColor.withOpacity(0.5),
  );
  static TextStyle blackBold18 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.blackColor,
  );
  static TextStyle whiteSemiBold18 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.whiteColor,
  );
  static TextStyle whiteBold18 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.whiteColor,
  );
  static TextStyle white05Bold18 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.whiteColor.withOpacity(0.5),
  );
  static TextStyle greyMedium18 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.greyColor,
  );
  static TextStyle redRegular18 = TextStyle(
    fontFamily: AppFonts.appMontserratRegularFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.orangeDarkColor1,
  );
  static TextStyle red2Medium18 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.redColor2,
  );
  static TextStyle redSemiBold18 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.redColor,
  );
  static TextStyle redMedium18 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.redColor,
  );
  static TextStyle blueBold18 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.primaryColor,
  );
  //20
  static TextStyle whiteBold20 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.020,
    color: AppColors.whiteColor,
  );
  static TextStyle blueSemiBold20 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.020,
    color: AppColors.primaryColor,
  );
  static TextStyle greyMedium20 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.020,
    color: AppColors.greyColor,
  );


  static TextStyle red2Medium20 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.02,
    color: AppColors.redColor2,
  );
  static TextStyle blackMedium20 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.02,
    color: AppColors.blackColor,
  );
  static TextStyle whiteMedium20 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.02,
    color: AppColors.whiteColor,
  );  static TextStyle blackSemiBold20 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.02,
    color: AppColors.blackColor,
  );
  static TextStyle blackBold20 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.02,
    color: AppColors.blackColor,
  );
  static TextStyle redSemiBold20 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.02,
    color: AppColors.redColor,
  );
  static TextStyle redMedium20 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.02,
    color: AppColors.redColor,
  );
  static TextStyle whiteSemiBold20 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.02,
    color: AppColors.whiteColor,
  );
  static TextStyle blueBold20 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.020,
    color: AppColors.primaryColor,
  );
  static TextStyle blackPoppinsSemiBold20 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.020,
    color: AppColors.blackColor,
  );
  static TextStyle whitePoppinsSemiBold20 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.020,
    color: AppColors.whiteColor,
  );
  //22
  static TextStyle blackBold22 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.022,
    color: AppColors.blackColor,
  );
  static TextStyle whiteSemiBold22 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.022,
    color: AppColors.whiteColor,
  );
  static TextStyle blueSemiBold22 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.022,
    color: AppColors.primaryColor,
  );
  static TextStyle blackSemiBold22 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.022,
    color: AppColors.blackColor,
  );
  //24
  static TextStyle skyBold24 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.024,
    color: AppColors.darkSkyColor,
  );
  static TextStyle blackSemiBold24 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.024,
    color: AppColors.blackColor,
  );
  static TextStyle whiteSemiBold24 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.024,
    color: AppColors.whiteColor,
  );
  static TextStyle blueBold24 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.024,
    color: AppColors.primaryColor,
  );
  static TextStyle whiteBold24 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.024,
    color: AppColors.whiteColor,
  );
  static TextStyle blackBold24 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.024,
    color: AppColors.blackColor,
  );
  static TextStyle grey1Bold24 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.024,
    color: AppColors.greyColor1,
  );

  //26
  static TextStyle blackBold26 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.026,
    color: AppColors.blackColor,
  );
  //28
  static TextStyle blueBold28 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.028,
    color: AppColors.primaryColor,
  );
  static TextStyle blackBold28 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.028,
    color: AppColors.blackColor,
  );
  static TextStyle whiteBold28 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.028,
    color: AppColors.whiteColor,
  );

  //28
  static TextStyle whiteBold40 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.040,
    color: AppColors.whiteColor,
  );



  // poppins
  static TextStyle blackPoppinsSemiBold24 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.024,
    color: AppColors.blackColor,
  );
  static TextStyle whitePoppinsSemiBold24 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.024,
    color: AppColors.whiteColor,
  );
  static TextStyle blackPoppinsBold24 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.024,
    color: AppColors.blackColor,
  );
  static TextStyle whitePoppinsBold24 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.024,
    color: AppColors.whiteColor,
  );
  static TextStyle whitePoppinsRegular18 = TextStyle(
    fontFamily: AppFonts.appMontserratRegularFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.whiteColor,
  );
  static TextStyle whitePoppinsMedium18 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.whiteColor,
  );
  static TextStyle whitePoppinsSemiBold18 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.whiteColor,
  );
  static TextStyle blackPoppinsSemiBold18 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.blackColor,
  );
  static TextStyle blackPoppinsRegular18 = TextStyle(
    fontFamily: AppFonts.appMontserratRegularFontFamily,
    fontSize: query.size.height * 0.018,
    color: AppColors.blackColor,
  );
  static TextStyle blackPoppinsBold20 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.02,
    color: AppColors.blackColor,
  );

  static TextStyle whitePoppinsBold20 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.02,
    color: AppColors.whiteColor,
  );
  static TextStyle blackPoppinsMedium16 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.blackColor,
  );
  static TextStyle whitePoppinsMedium16 = TextStyle(
    fontFamily: AppFonts.appMontserratMediumFontFamily,
    fontSize: query.size.height * 0.016,
    color: AppColors.whiteColor,
  );

  //28
  static TextStyle whiteSemiBold28 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.028,
    color: AppColors.whiteColor,
  );
  static TextStyle blackSemiBold28 = TextStyle(
    fontFamily: AppFonts.appMontserratSemiBoldFontFamily,
    fontSize: query.size.height * 0.028,
    color: AppColors.blackColor,
  );

  //32
  static TextStyle whiteBold32 = TextStyle(
    fontFamily: AppFonts.appMontserratBoldFontFamily,
    fontSize: query.size.height * 0.032,
    color: AppColors.whiteColor,
  );

}
