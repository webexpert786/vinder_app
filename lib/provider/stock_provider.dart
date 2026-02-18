import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:vinder_carlising_app/app_utils/progress_loader/close_loader.dart';
import 'package:vinder_carlising_app/app_utils/progress_loader/show_loader.dart';
import '../api_service/api_request/auth_request.dart';
import '../api_service/api_request/stock_request.dart';
import '../api_service/api_response/stock_detail_response.dart';
import '../app_constants/app_validation.dart';
import '../app_utils/common_widgets/common_widget.dart';
import '../app_utils/overlay_support/overlays.dart';


class StockProvider with ChangeNotifier {
  StockProvider.initial(
      {required BuildContext buildContext, String? from,String? id}) {
    context = buildContext;
    if(from=="carDetailScreen"){
      getStockDetailData(id??"");
    }
  }


  BuildContext? context;
  StockDetailResponse? stockDetailResponse;

  // register api
  void register(Map dataValue, VoidCallback success) async {
    if (await CommonWidget().checkInternetConnection()) {
      showLoader(context!);
      var apiResponse = await AuthRequest().register(dataValue);
      closeLoader(context!);
      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse.body);
        var status = jsonData["status"];
        var message = jsonData["message"];
        if (status == true) {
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


// get stock data
  getStockDetailData(String stockId) async {
    if (await CommonWidget().checkInternetConnection()) {
      showLoader(context!);
      var apiResponse = await StockRequest().stockDetail(stockId);
      closeLoader(context!);
      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse.body);
        var status = jsonData["status"];
        if (status == true) {
          stockDetailResponse = StockDetailResponse.fromJson(json.decode(apiResponse.body));
          debugPrint("stockDetailResponse..$stockDetailResponse");
          notifyListeners();
        }else{
          toast(jsonData["message"]);
        }
      } else {
        toast("Fail to fetch");
        notifyListeners();
      }
    } else {
      toast("Please check your internet connection status.");
    }
  }

  leadsStore(Map data,VoidCallback success) async {
    if (await CommonWidget().checkInternetConnection()) {
      showLoader(context!);
      var apiResponse = await StockRequest().leadsStore(data);
      closeLoader(context!);
      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse.body);
        var status = jsonData["status"];
        if (status == true) {
          success();
          notifyListeners();
        }else{
          toast(jsonData["message"]);
        }
      } else {
        toast("Fail to fetch");
        notifyListeners();
      }
    } else {
      toast("Please check your internet connection status.");
    }
  }
}

