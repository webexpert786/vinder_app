import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:swipe_cards/swipe_cards.dart';
import 'package:vinder_carlising_app/app_utils/progress_loader/close_loader.dart';
import 'package:vinder_carlising_app/app_utils/progress_loader/show_loader.dart';
import '../api_service/api_request/stock_request.dart';
import '../api_service/api_response/search_list_response.dart';
import '../api_service/api_response/short_list_response.dart';
import '../api_service/api_response/stock_list_response.dart';
import '../app_utils/common_widgets/common_widget.dart';
import '../app_utils/overlay_support/overlays.dart';
import '../app_utils/shared_preference/preference_key_values.dart';


class DashboardProvider with ChangeNotifier {
  DashboardProvider.initial(
      {required BuildContext buildContext, String? from,String? id}) {
    context = buildContext;
    if(from=="customTabScreen"){
      getData("");
      stockShortlistApi("like");
    }
  }


  BuildContext? context;
  String? dealerId;
  StockListResponse? stockListResponse;
  StockListResponse? searchStockListResponse;
  ShortListResponse? shortListResponse;
  MatchEngine? matchEngine;
  List<SwipeItem>? swipeItems;
  SearchListResponse? searchListResponse;
  List<Features>? featureList;


  getData(String searchText) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    dealerId = preferences.getString(PreferencesValue.dealerId);
    Map dataValue={
      "dealer_id":dealerId.toString(),
      "device_id":await CommonWidget().getDeviceId(),
      "search_text":searchText
    };
    debugPrint("dataValue..$dataValue");
    getScanStockData(dataValue,"home",(){

    });
    Map searchDataValue={
      "dealer_id":dealerId.toString(),
      "device_id":await CommonWidget().getDeviceId(),
    };
    print("searchDataValue..$searchDataValue");
    stockSearchApi(searchDataValue);
  }


// get scan stock data
//   getScanStockData(Map data) async {
//     if (await CommonWidget().checkInternetConnection()) {
//       var apiResponse = await StockRequest().scanDealer(data);
//       if (apiResponse != null) {
//         var jsonData = jsonDecode(apiResponse.body);
//         var status = jsonData["status"];
//         if (status == true) {
//           stockListResponse = StockListResponse.fromJson(json.decode(apiResponse.body));
//           debugPrint("stockListResponse..$stockListResponse");
//           if(stockListResponse?.result!=null){
//             swipeItems = stockListResponse?.result!.map((car) {
//               return SwipeItem(
//                 likeAction: () async {
//                   debugPrint("likeAction..");
//                   Map dataValue={
//                     "type":"like",
//                     "stock_id":car.id.toString(),
//                     "device_id":await CommonWidget().getDeviceId(),
//                     "dealer_id":dealerId
//                   };
//                   debugPrint("dataValue..$dataValue");
//                   stockInteractionStoreData(dataValue,"like");
//                 },
//                 nopeAction: () async {
//                   debugPrint("nopeAction..");
//                   Map dataValue={
//                     "type":"dislike",
//                     "stock_id":car.id.toString(),
//                     "device_id":await CommonWidget().getDeviceId(),
//                     "dealer_id":dealerId
//                   };
//                   debugPrint("dataValue..$dataValue");
//                   stockInteractionStoreData(dataValue,"dislike");
//                 }
//               );
//             }).toList();
//             matchEngine = MatchEngine(swipeItems: swipeItems);
//             notifyListeners();
//           }
//           notifyListeners();
//         }else{
//           toast(jsonData["message"]);
//         }
//       } else {
//         toast("Fail to fetch");
//         notifyListeners();
//       }
//     } else {
//       toast("Please check your internet connection status.");
//     }
//   }

  getScanStockData(Map data,String type,VoidCallback success) async {
    if (await CommonWidget().checkInternetConnection()) {
      // showLoader(context!);
      var apiResponse = await StockRequest().scanDealer(data);
      // closeLoader(context!);
      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse.body);
        if (jsonData["status"] == true) {
          if(type=="search"){
            searchStockListResponse = StockListResponse.fromJson(json.decode(apiResponse.body));
          }else{
            stockListResponse = StockListResponse.fromJson(json.decode(apiResponse.body));
          }
          success();
          if (stockListResponse?.result != null &&
              stockListResponse!.result!.isNotEmpty) {

            swipeItems = stockListResponse!.result!.map((car) {
              return SwipeItem(
                content: car,
                likeAction: () async {
                  Map dataValue = {
                    "type": "like",
                    "stock_id": car.id.toString(),
                    "device_id": await CommonWidget().getDeviceId(),
                    "dealer_id": dealerId
                  };
                  stockInteractionStoreData(dataValue, "like");
                },
                nopeAction: () async {
                  Map dataValue = {
                    "type": "dislike",
                    "stock_id": car.id.toString(),
                    "device_id": await CommonWidget().getDeviceId(),
                    "dealer_id": dealerId
                  };
                  stockInteractionStoreData(dataValue, "dislike");
                },
              );
            }).toList();

            matchEngine = MatchEngine(swipeItems: swipeItems);
          }
          notifyListeners();
        } else {
          toast(jsonData["message"]);
        }
      } else {
        toast("Fail to fetch");
      }
    } else {
      toast("Please check your internet connection status.");
    }
  }


  stockInteractionStoreData(Map data,String type) async {
    if (await CommonWidget().checkInternetConnection()) {
      showLoader(context!);
      var apiResponse = await StockRequest().stockInteractionStore(data);
      closeLoader(context!);
      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse.body);
        var status = jsonData["status"];
        if (status == true) {
          if(type=="like"){
            toast("Shortlist Successfully");
            stockShortlistApi("like");
          }else{
            toast("Dismiss Successfully");
            stockShortlistApi("dislike");
          }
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

  // get stock short list
  stockShortlistApi(String type) async {
    if (await CommonWidget().checkInternetConnection()) {
      final deviceId=await CommonWidget().getDeviceId();
      var apiResponse = await StockRequest().stockShortlist(deviceId,type,dealerId??"");
      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse.body);
        var status = jsonData["status"];
        if (status == true) {
          shortListResponse = ShortListResponse.fromJson(json.decode(apiResponse.body));
          debugPrint("shortListResponse..$shortListResponse");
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


  stockSearchApi(Map data) async {
    if (await CommonWidget().checkInternetConnection()) {
      var apiResponse = await StockRequest().stockSearch(data);
      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse.body);
        var status = jsonData["status"];
        if (status == true) {
          searchListResponse = SearchListResponse.fromJson(json.decode(apiResponse.body));
          debugPrint("searchListResponse..$searchListResponse");
          if(searchListResponse?.result!=null){
            featureList=searchListResponse?.result?.features ?? [];
            notifyListeners();
          }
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

  clearSearchApi() async {
    Map dataValue={
      "device_id":await CommonWidget().getDeviceId(),
    };
    if (await CommonWidget().checkInternetConnection()) {
      showLoader(context!);
      var apiResponse = await StockRequest().clearSearch(dataValue);
      closeLoader(context!);
      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse.body);
        var status = jsonData["status"];
        if (status == true) {
          Map searchDataValue={
            "dealer_id":dealerId.toString(),
            "device_id":await CommonWidget().getDeviceId(),
          };
          debugPrint("searchDataValue..$searchDataValue");
          stockSearchApi(searchDataValue);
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

