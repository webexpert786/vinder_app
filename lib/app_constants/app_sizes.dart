import 'package:flutter/material.dart';

class AppSizes {
  static double screenHeight = 0.0;
  static double screenWidth = 0.0;


  static bool land = false;
  static late MediaQueryData query;

  static init(BuildContext context) {
    query = MediaQuery.of(context);
    screenWidth = query.size.width;
    screenHeight = query.size.height - query.padding.vertical;
    land = screenWidth>screenHeight;
  }

  static double scalePixel(double px) {
    return px * (land ? screenHeight : screenWidth) / 100;
  }

  static double mapValue(x,inMin,inMax,outMin,outMax){
    return (x - inMin) * (outMax - outMin) / (inMax - inMin) + outMin;
  }

  static double scalePt(double pt){
    return (land?screenHeight:screenWidth)*(pt)/375;
  }




  double horizontalPadding = 0.03;
  double listviewBottomPadding = 0.05;
  double largeListViewBottomPadding = 0.08;
  double extraLargeListViewBottomPadding = 0.1;
  double semiHorizontalPadding = 0.02;
  double smallHorizontalPadding = 0.01;
  double xsmallHorizontalPadding = 0.015;
  double verticalPadding = 0.02;
  double smallverticalPadding = 0.01;
  double mediumVerticalPadding = 0.04;
  double semiLargeVerticalPadding = 0.06;
  double logoHeight = 0.13;
  double buttonHeight = 0.06;
  double largeButtonHeight = 0.1;
  double smallButtonHeight = 0.08;
  double toolBarHeight = 0.105;

  ///
  double textfieldBorderRadius = 0.02;
  double mediumBorderRadius = 0.04;
  double smallBorderRadius = 0.03;
  double xsmallBorderRadius = 0.015;
  double largeBorderRadius = 0.06;
  double extraLargeBorderRadius = 0.1;
  double normalFontSize = 0.02;
  double semiLargeFontSize = 0.024;
  double xSemiLargeFontSize = 0.022;
  double simpleFontSize = 0.018;
  double xSimpleFontSize = 0.017;
  double mediumFontSize = 0.015;
  double xmediumFontSize = 0.0135;
  double starSize = 0.06;
  double iconWidth = 60;
  double iconHeight = 60;
  double emojiSize = 30;
  double iconSize = 30;

  //
  static double one = 1;
  static double oneHalf = 1.5;
  static double two = 2;
  static double three = 3;
  static double five = 5;
  static double six = 6;
  static double eight = 8;
  static double ten = 10;
  static double eleven = 11;
  static double twelve = 12;
  static double thirteen = 13;
  static double forTeen = 14;
  static double fifTeen = 15;
  static double sixTeen = 16;
  static double seventeen = 17;
  static double eighteen = 18;
  static double twenty = 20;
  static double twentyOne = 21;
  static double twentyTwo = 22;
  static double twentyFour = 24;
  static double twentyFive = 25;
  static double twentySix = 26;
  static double twentySeven = 27;
  static double twentyEight = 28;
  static double thirty = 30;
  static double thirtyOne = 31;
  static double thirtyTwo = 32;
  static double thirtyFive = 35;
  static double thirtySix = 36;
  static double forty = 40;
  static double sixty = 60;
  static double sixtyFive = 65;
  static double fortySeven = 47;
  static double fortyFive = 45;
  static double fortyThree = 43;
  static double fortyEight = 48;
  static double fifty = 50;
  static double fiftyOne = 51;
  static double seventy = 70;
  static double seventyFive = 75;
  static double eighty = 80;
  static double eightyFive = 85;
  static double eightyFour = 84;
  static double fiftyFive = 55;
  static double ninety = 90;
  static double hundred = 100;
  static double oneTen = 110;
  static double oneTwenty = 120;
  static double oneThirty = 130;
  static double oneFifty = 150;
  static double oneSeventy = 170;
  static double oneEighty = 180;
  static double twoHundred= 200;
  static double twoHundredTwenty= 220;
  static double twoFifty= 250;
  static double twoSeventy= 270;
  static double threeHundred= 300;
  static EdgeInsets padding1 = const EdgeInsets.all(1);
  static EdgeInsets padding2 = const EdgeInsets.all(2);
  static EdgeInsets padding3 = const EdgeInsets.all(3);
  static EdgeInsets padding4 = const EdgeInsets.all(4);
  static EdgeInsets padding5 = const EdgeInsets.all(5);
  static EdgeInsets padding8 = const EdgeInsets.all(8);
  static EdgeInsets padding9 = const EdgeInsets.all(9);
  static EdgeInsets padding10 = const EdgeInsets.all(10);
  static EdgeInsets padding12 = const EdgeInsets.all(12);
  static EdgeInsets padding13 = const EdgeInsets.all(13);
  static EdgeInsets padding15 = const EdgeInsets.all(15);
  static EdgeInsets padding20 = const EdgeInsets.all(20);
  static EdgeInsets padding25 = const EdgeInsets.all(25);
  static EdgeInsets margin0_0_0_50 = const EdgeInsets.only(left: 0, right: 0, top: 0, bottom: 50);
  static EdgeInsets margin10_10_2_10 = const EdgeInsets.only(left: 10,right: 10,top: 2,bottom: 10);
  static EdgeInsets margin10_10_10_0 = const EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 0);
  static EdgeInsets margin10_10_15_15 = const EdgeInsets.only(left: 10,right: 10,top: 15,bottom: 15);
  static EdgeInsets margin15_15_8_8 = const EdgeInsets.only(left: 15, right: 15, top: 8, bottom: 8);
  // static EdgeInsets margin15_15_0_0 = const EdgeInsets.only(left: 15, right: 15, top: 0, bottom: 0);
  static EdgeInsets margin15_15_10_10 = const EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10);
  static EdgeInsets margin15_15_0_0 = const EdgeInsets.only(left: 15, right: 15, top: 0, bottom: 0);
  static EdgeInsets margin15_15_5_5 = const EdgeInsets.only(left: 15, right: 15, top: 5, bottom: 5);
  static EdgeInsets margin10_10_0_0 = const EdgeInsets.only(left: 10, right: 10, top: 0, bottom: 0);
  static EdgeInsets margin5_5_0_0 = const EdgeInsets.only(left: 5, right: 5, top: 0, bottom: 0);
  static EdgeInsets margin0_5_0_5 = const EdgeInsets.only(left: 0, right: 5, top: 0, bottom: 5);
  static EdgeInsets margin5_5_10_10 = const EdgeInsets.only(left: 5, right: 5, top: 10, bottom: 10);
  static EdgeInsets margin0_0_5_5 = const EdgeInsets.only(left: 0, right: 0, top: 5, bottom: 5);
  static EdgeInsets margin5_0_0_0 = const EdgeInsets.only(left: 5, right: 0, top: 0, bottom: 0);
  static EdgeInsets margin0_20_40_0 = const EdgeInsets.only(left: 0, right: 20, top: 40, bottom: 0);
  static EdgeInsets margin0_0_70_0 = const EdgeInsets.only(left: 0, right: 0, top: 70, bottom: 0);
  static EdgeInsets margin0_0_0_10 = const EdgeInsets.only(left: 0, right: 0, top: 0, bottom: 10);
  static EdgeInsets margin0_0_10_10 = const EdgeInsets.only(left: 0, right: 0, top: 10, bottom: 10);
  static EdgeInsets margin0_0_20_20 = const EdgeInsets.only(left: 0, right: 0, top: 20, bottom: 20);
  static EdgeInsets margin0_0_15_15 = const EdgeInsets.only(left: 0, right: 0, top: 15, bottom: 15);
  static EdgeInsets margin10_10_20_20 = const EdgeInsets.only(left: 10, right: 10, top: 20, bottom: 20);
  static EdgeInsets margin20_20_5_5 = const EdgeInsets.only(left: 20, right: 20, top: 5, bottom: 5);
  static EdgeInsets margin20_20_0_20 = const EdgeInsets.only(left: 20, right: 20, top: 0, bottom: 20);
  static EdgeInsets margin10_10_5_5 = const EdgeInsets.only(left: 10, right: 10, top: 5, bottom: 5);
  static EdgeInsets margin10_10_10_10 = const EdgeInsets.only(left: 8, right: 8, top: 15, bottom: 15);
  static EdgeInsets margin10_10_25_0 = const EdgeInsets.only(left: 10, right: 10, top: 30, bottom: 0);
  static EdgeInsets margin20_0_20_0 = const EdgeInsets.only(left: 20, right: 0, top: 20, bottom: 0);
  static EdgeInsets margin20_0_10_0 = const EdgeInsets.only(left: 20, right: 0, top: 10, bottom: 0);
  static EdgeInsets margin20_20_10_10 = const EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 10);
}
