import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import '../../app_constants/app_colors.dart';
import '../../app_constants/app_sizes.dart';
import '../../app_constants/app_theme_styles.dart';

class CommonWidget {

  static verticalSizedBox(double height) {
    return SizedBox(height: AppSizes.screenHeight * height);
  }


  titleTextField({required String title}){
    return Text(" $title",style: AppThemeStyles.blackSemiBold18);
  }

  Widget getTextField({
    required TextEditingController controller,
    suffixIcon,
    prefixIcon,
    readOnly =false,
    maxLines = 1,
    double? borderRadius,
    required String hintText,
    Function()? ontap,
    int? maxLength,
    bool border=true,
    EdgeInsets? contentPadding,
    Color? fillColor,
    Color? borderColor,
    double? fontSize,
    bool? isCapital,
    bool? obsecure,
    String? Function(String?)? validator,
    bool? isNoKeyboard,
    Function(String)? onChanged,
    int? maxLine,
    int? limitNo=500,
    bool? isAutoFocus,
    required BuildContext context,
    bool? isBorder,
    List<TextInputFormatter>? filterPattern,
    Iterable<String>? autofillHints,
    bool isEdit=false,
    autoValidateOff = false,
    TextStyle? hintTextStyle,
    TextStyle? textStyle,
  }){
    return TextFormField(
      autofillHints: autofillHints,
      controller: controller,
      textCapitalization: isCapital!=null?TextCapitalization.words:TextCapitalization.none,
      maxLines: maxLines,
      onTap: ontap,
      autofocus: isAutoFocus??false,
      obscureText: obsecure ?? false,
      maxLength: maxLength,
      readOnly: readOnly,
      cursorColor: AppColors.blackColor,
      onChanged: onChanged,
      keyboardType: isNoKeyboard!=null?TextInputType.number:null,
      autovalidateMode: autoValidateOff == true
          ? AutovalidateMode.disabled
          : AutovalidateMode.onUserInteraction,
      inputFormatters: filterPattern??(isNoKeyboard!=null? <TextInputFormatter>[
        FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(limitNo),
      ]:null),
      style:textStyle??(isEdit==true? AppThemeStyles.blackMedium18: AppThemeStyles.blackMedium18),
      decoration:InputDecoration(
          hintText: hintText,
          suffixIcon: suffixIcon,
          errorMaxLines: 3,
          prefixIcon: prefixIcon,
          fillColor: fillColor,
          filled: true,
          contentPadding: contentPadding??AppSizes.margin15_15_8_8,
          focusedBorder: isBorder==true?InputBorder.none: OutlineInputBorder(
              borderSide:  BorderSide(color: borderColor??AppColors.blackColor.withOpacity(0.3), width: 1),
              borderRadius: BorderRadius.circular(borderRadius??AppSizes.ten)
          ),
          enabledBorder:  isBorder==true?InputBorder.none: OutlineInputBorder(
              borderSide:  BorderSide(color: borderColor??AppColors.blackColor.withOpacity(0.3), width:1),
              borderRadius: BorderRadius.circular(borderRadius??AppSizes.ten)
          ),
          errorBorder:   isBorder==true?InputBorder.none:  OutlineInputBorder(
              borderSide:   BorderSide(color: borderColor??AppColors.blackColor.withOpacity(0.3), width:1),
              borderRadius: BorderRadius.circular(borderRadius??AppSizes.ten)
          ),
          focusedErrorBorder:   isBorder==true?InputBorder.none:  OutlineInputBorder(
              borderSide:   BorderSide(color: borderColor??AppColors.blackColor.withOpacity(0.3), width:1),
              borderRadius: BorderRadius.circular(borderRadius??AppSizes.ten)
          ),
          border: isBorder==true?InputBorder.none: OutlineInputBorder(
              borderSide:  BorderSide(color:borderColor??AppColors.blackColor.withOpacity(0.3),width:1),
              borderRadius: BorderRadius.circular(borderRadius??AppSizes.ten)
          ),
          hintStyle:hintTextStyle??AppThemeStyles.blackRegular16
      ),
      validator:validator,
    );
  }


  // common button
  static Widget commonButton({
    required String buttonName,
    required Color? buttonColor,
    double? borderRadius,
    VoidCallback? onTap,
    bool? textBlackColor,
    bool? textRedColor,
    String? iconImage,
    Color? borderColor,
    Color? iconColor,
    Color? iconImageColor,
    bool? arrowIcon=false,
    IconData? icon,
    bool? regularBlackFont=false,
    bool? isApplied,
    bool? isDarkBlueText,
    TextStyle? textStyle,
  }){
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding:AppSizes.margin10_10_5_5,
          surfaceTintColor: Colors.transparent,
          shadowColor: Colors.transparent,
          disabledForegroundColor: Colors.transparent,
          disabledBackgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius??10),
          ),
          backgroundColor:buttonColor,
          elevation: 0,
          side:BorderSide(
            color:borderColor??Colors.transparent,
          ),
        ),
        onPressed: onTap??(){},
        child: Padding(
          padding:isApplied==true? const EdgeInsets.only(left: 10,right: 10): const EdgeInsets.only(left: 0,right: 0),
          child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if(icon!=null)
                    Icon(icon,color: iconColor??AppColors.whiteColor),
                  if(icon!=null)
                    SizedBox(
                      width: AppSizes.five,
                    ),
                  Text(buttonName,style:textStyle??(textBlackColor==true? AppThemeStyles.blackBold18:AppThemeStyles.whiteBold18)),
                ],
              )),
        )
    );
  }
  String capitalizeFirst(String? text) {
    if (text == null || text.isEmpty) return "";
    return text[0].toUpperCase() + text.substring(1);
  }
  chipText(String text) {
    return Container(
      padding: AppSizes.margin15_15_10_10,
      decoration: BoxDecoration(
          color: AppColors.darkGrayColor,
          borderRadius: BorderRadius.circular(AppSizes.hundred)
      ),
      child: Text(text, style: AppThemeStyles.whiteMedium16),
    );
  }
   chip(String text,String image) {
    return Container(
      padding: AppSizes.margin15_15_10_10,
      decoration: BoxDecoration(
          color: AppColors.darkGrayColor,
          borderRadius: BorderRadius.circular(AppSizes.hundred)
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(image,height: AppSizes.twenty,width: AppSizes.twenty),
          SizedBox(
            width: AppSizes.five,
          ),
          Text(text, style: AppThemeStyles.whiteMedium16),
        ],
      ),
    );
  }

  Future<bool> checkInternetConnection() async {
    bool isConnected = false;
    final connectivityResult = await (Connectivity().checkConnectivity());
    debugPrint("connectivityResult..${connectivityResult[0]}");
    if (connectivityResult[0] == ConnectivityResult.none) {
      isConnected = false;
    }else{
      isConnected = true;
    }
    debugPrint("isConnected..$isConnected");
    return isConnected;
  }

  Future<String> getDeviceId() async {
    final deviceInfo = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      print("androidInfo.id...${androidInfo.id}");
      return androidInfo.id;
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return iosInfo.identifierForVendor ?? "Unknown";
    }
    return "Unsupported Platform";
  }

  Widget noDataFoundWidget(
      String title,
      String? subTitle,
      String imagePath,
      ) {
    return Center(
      child: ListView(
        shrinkWrap: true,
        padding: EdgeInsets.all(AppSizes.screenWidth * 0.03),
        physics: const NeverScrollableScrollPhysics(),
        children: [
          Image.asset(
            // "assets/images/png/no_car_data.png",
            imagePath,
            height: AppSizes.screenHeight * 0.45,
            fit: BoxFit.fitHeight,
          ),
          // SizedBox(height: 10),
          // Text(
          //   title,
          //   style: AppThemeStyles.whitePoppinsSemiBold18,
          //   textAlign: TextAlign.center,
          // ),
          // subTitle != null
          //     ? Text(
          //   subTitle.toString(),
          //   style: AppThemeStyles.whitePoppinsRegular16,
          //   textAlign: TextAlign.center,
          // )
          //     : const SizedBox(),
        ],
      ),
    );
  }
}