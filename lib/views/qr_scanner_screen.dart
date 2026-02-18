import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:vinder_carlising_app/app_constants/app_theme_styles.dart';
import 'package:vinder_carlising_app/app_utils/common_widgets/common_widget.dart';
import '../app_constants/app_colors.dart';
import '../app_constants/app_sizes.dart';
import '../app_routes/app_routes.dart';
import '../app_utils/shared_preference/preference_util.dart';
import '../provider/stock_provider.dart';


class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen({super.key});

  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  String? dealerId;
  bool isApiCalled = false;
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<StockProvider>(
        create: (_) =>
            StockProvider.initial(buildContext: context, from: "qrScannerScreen"),
        child: Consumer<StockProvider>(builder: (context, stockProvider, child) {
          return Scaffold(
            backgroundColor: AppColors.whiteColor,
            bottomSheet:Padding(
              padding: AppSizes.padding20,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: AppSizes.fifty,
                    child: CommonWidget.commonButton(
                        buttonName:"SCAN",
                        buttonColor: dealerId==null?AppColors.blackColor.withOpacity(0.4):AppColors.blackColor,
                        borderRadius: 5,
                        onTap: dealerId==null?null:() async {
                          print("complete...123212121");
                          Map dataValue ={
                            "role_id":"3",
                            "device_id":await CommonWidget().getDeviceId(),
                            "device_type":Platform.isAndroid?"1":"2",
                            "dealer_id":dealerId.toString()
                          };
                          stockProvider.register(
                              dataValue,
                              (){
                                PreferenceUtils().setDealerId(dealerId:dealerId.toString());
                                Navigator.pushNamed(context, RouteNames.welcomeScreen);
                              }
                          );
                        }
                    ),
                  ),
                  SizedBox(
                      height:AppSizes.forty
                  ),
                ],
              ),
            ),
            body: Padding(
              padding:AppSizes.padding20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: MediaQuery.of(context).size.height * 0.35,
                    width: double.infinity,
                    color: AppColors.whiteColor,
                    child: QRView(
                      key: qrKey,
                      cameraFacing: CameraFacing.back,
                      onQRViewCreated: (controller) =>
                          onQRViewCreated(controller, stockProvider),
                      overlay: QrScannerOverlayShape(
                          overlayColor: AppColors.whiteColor,
                          borderColor: Colors.black,
                          borderRadius: 16,
                          borderLength: 40,
                          borderWidth: 10,
                          cutOutSize: MediaQuery.of(context).size.width
                          // overlayColor: AppColors.transparent
                      ),
                    ),
                  ),
                  SizedBox(
                      height:20
                  ),
                  Text("Scan Dealer QR Code",style: AppThemeStyles.blackSemiBold20)
                ],
              ),
            ),
          );
        }));
  }
  void onQRViewCreated(QRViewController controller, StockProvider stockProvider) {
    controller.scannedDataStream.listen((scanData) async {
      if (isApiCalled) return;
      final code = scanData.code.toString();
      final match = RegExp(r'dealer_id:(\d+)').firstMatch(code);
      dealerId = match?.group(1);
      debugPrint("dealerId..$dealerId");
      if (dealerId != null) {
        Map dataValue = {
          "role_id": "3",
          "device_id": await CommonWidget().getDeviceId(),
          "device_type": Platform.isAndroid ? "1" : "2",
          "dealer_id": dealerId.toString()
        };
        stockProvider.register(
          dataValue,
              () {
            PreferenceUtils().setDealerId(dealerId: dealerId.toString());
            Navigator.pushNamed(context, RouteNames.welcomeScreen);
          },
        );
        setState(() {
          isApiCalled = true;
        });
      }
    });
  }
  // void onQRViewCreated(QRViewController controller,StockProvider stockProvider) {
  //   controller.scannedDataStream.listen((scanData) async {
  //     final code = scanData.code.toString();
  //     final match = RegExp(r'dealer_id:(\d+)').firstMatch(code);
  //      dealerId = match?.group(1);
  //      debugPrint("dealerId..$dealerId");
  //     Map dataValue ={
  //       "role_id":"3",
  //       "device_id":await CommonWidget().getDeviceId(),
  //       "device_type":Platform.isAndroid?"1":"2",
  //       "dealer_id":dealerId.toString()
  //     };
  //     stockProvider.register(
  //         dataValue,
  //             (){
  //           PreferenceUtils().setDealerId(dealerId:dealerId.toString());
  //           Navigator.pushNamed(context, RouteNames.welcomeScreen);
  //         }
  //     );
  //      setState(() {
  //
  //      });
  //   });
  // }
}
