import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:vinder_carlising_app/app_utils/progress_loader/close_loader.dart';
import 'package:vinder_carlising_app/app_utils/progress_loader/show_loader.dart';
import '../api_service/api_request/comparison_request.dart';
import '../api_service/api_response/comparison_list_response.dart';
import '../api_service/api_response/stock_detail_response.dart';
import '../app_constants/app_validation.dart';
import '../app_utils/common_widgets/common_widget.dart';
import '../app_utils/overlay_support/overlays.dart';


class ComparisonProvider with ChangeNotifier {
  ComparisonProvider.initial(
      {required BuildContext buildContext, String? from,String? id}) {
    context = buildContext;
    if(from=="compareMatchScreen"){
      Map dataValue={
        "stock_ids":id
      };
      print("dataValue...$dataValue");
      aiCarCompare(dataValue,(){

      });
    }
  }


  BuildContext? context;
  StockDetailResponse? stockDetailResponse;
  ComparisonListResponse? comparisonListResponse;

  // ai compare api
  void aiCarCompare(Map dataValue, VoidCallback success) async {
    if (await CommonWidget().checkInternetConnection()) {
      showLoader(context!);
      var apiResponse = await ComparisonRequest().aiCarCompare(dataValue);
      closeLoader(context!);
      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse.body);
        var status = jsonData["status"];
        var message = jsonData["message"];
        if (status == true) {
          comparisonListResponse = ComparisonListResponse.fromJson(json.decode(apiResponse.body));
          debugPrint("comparisonListResponse..$comparisonListResponse");
          success();
          notifyListeners();
        } else {
          toast(message);
        }
      } else {
        toast(AppValidation.failToRegister);
      }
    } else {
      toast(AppValidation.internetConnection);
    }
  }

}

