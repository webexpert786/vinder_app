import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:vinder_carlising_app/app_utils/overlay_support/overlays.dart';
import '../../app_constants/app_colors.dart';
import '../../app_constants/app_sizes.dart';
import '../../app_constants/app_theme_styles.dart';
import '../../app_constants/app_validation.dart';
import '../../app_utils/common_widgets/animated_alert_dialog.dart';
import '../../app_utils/common_widgets/common_widget.dart';
import '../../provider/stock_provider.dart';


class ContactFormPop extends StatefulWidget{
  String stockId;
  String salePerson;
  ContactFormPop({super.key,required this.stockId,required this.salePerson});

  @override
  State<ContactFormPop> createState() => _ContactFormPopState();
}

class _ContactFormPopState extends State<ContactFormPop> {
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController messageController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();


  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<StockProvider>(
        create: (_) => StockProvider.initial(buildContext: context, from: "contactFormPop"),
        child: Consumer<StockProvider>(builder: (context, stockProvider, child) {
          return AnimatedAlertDialog(
            child: Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSizes.twenty),
                  border: Border.all(
                    color: AppColors.whiteColor,
                  )
              ),
              child: Form(
                key: formKey,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          Center(
                            child: Text(
                                "Send Message",
                                style: AppThemeStyles.blackBold22
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: GestureDetector(
                              onTap: (){
                                Navigator.pop(context);
                              },
                              child: CircleAvatar(
                                radius: 14,
                                backgroundColor: AppColors.blackColor,
                                child: Icon(
                                  Icons.clear,color: AppColors.whiteColor,
                                  size: AppSizes.sixTeen,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      CommonWidget.verticalSizedBox(AppSizes().verticalPadding),
                      CommonWidget().titleTextField(title:"Name"),
                      CommonWidget.verticalSizedBox(AppSizes().smallverticalPadding),
                      fullNameField(),
                      CommonWidget.verticalSizedBox(AppSizes().verticalPadding),
                      CommonWidget().titleTextField(title:"Phone Number"),
                      CommonWidget.verticalSizedBox(AppSizes().smallverticalPadding),
                      phoneNumberField(),
                      CommonWidget.verticalSizedBox(AppSizes().verticalPadding),
                      CommonWidget().titleTextField(title:"Message"),
                      CommonWidget.verticalSizedBox(AppSizes().smallverticalPadding),
                      messageField(),
                      SizedBox(height: AppSizes.screenHeight * 0.04),
                      SizedBox(
                        width:double.infinity,
                        height:50,
                        child: CommonWidget.commonButton(
                          buttonName:"SUBMIT",
                          borderRadius: AppSizes.five,
                          buttonColor:
                          AppColors.blackColor,
                          textBlackColor:false,
                          onTap: () async {
                            if(formKey.currentState?.validate()??false){
                              Map dataValue={
                                "name":nameController.text,
                                "phone":phoneNumberController.text,
                                "stock_id":widget.stockId,
                                "sale_person":widget.salePerson,
                                "device_id":await CommonWidget().getDeviceId(),
                                "message":messageController.text
                              };
                              stockProvider.leadsStore(dataValue, (){
                                toast("Your message has been sent successfully. The dealer will contact you shortly.");
                                Navigator.pop(context);
                                nameController.clear();
                                phoneNumberController.clear();
                                messageController.clear();
                              });
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }));

  }

  Widget fullNameField() {
    return CommonWidget().getTextField(
        fillColor: AppColors.whiteColor,
        autofillHints: [AutofillHints.name],
        controller: nameController,
        hintText:"Full Name",
        context: context,
        filterPattern:<TextInputFormatter>[
          LengthLimitingTextInputFormatter(25),
        ],
        borderRadius: AppSizes.five,
        validator: (String? value) {
          if (value == null || value.isEmpty) {
            return AppValidation.nameEmptyMessage;
          }
          return null;
        }
    );
  }
  Widget phoneNumberField() {
    return CommonWidget().getTextField(
        fillColor: AppColors.whiteColor,
        autofillHints: [AutofillHints.name],
        controller: phoneNumberController,
        hintText:"Phone Number",
        context: context,
        limitNo: 10,
        isNoKeyboard:true,
        borderRadius: AppSizes.five,
        validator: (String? value) {
          if (value == null || value.isEmpty) {
            return AppValidation.phoneNoEmptyMessage;
          }
          return null;
        }
    );
  }

  Widget messageField() {
    return CommonWidget().getTextField(
        fillColor: AppColors.whiteColor,
        autofillHints: [AutofillHints.name],
        controller: messageController,
        hintText:"Message",
        context: context,
        borderRadius: AppSizes.five,
      maxLines: 5,
        validator: (String? value) {
          if (value == null || value.isEmpty) {
            return AppValidation.messageEmpty;
          }
          return null;
        }
    );
  }

}
