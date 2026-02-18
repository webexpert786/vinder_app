import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:vinder_carlising_app/app_utils/progress_loader/close_loader.dart';
import 'package:vinder_carlising_app/app_utils/progress_loader/show_loader.dart';
import '../api_service/api_request/auth_request.dart';
import '../api_service/api_request/quiz_request.dart';
import '../api_service/api_request/stock_request.dart';
import '../api_service/api_response/quiz_list_response.dart';
import '../api_service/api_response/stock_detail_response.dart';
import '../app_constants/app_validation.dart';
import '../app_utils/common_widgets/common_widget.dart';
import '../app_utils/overlay_support/overlays.dart';


class QuizProvider with ChangeNotifier {
  QuizProvider.initial(
      {required BuildContext buildContext, String? from,String? id}) {
    context = buildContext;
    if(from=="questionScreen"){
      getQuizList();
    }
  }


  BuildContext? context;
  QuizListResponse? quizListResponse;

// get quiz data
  getQuizList() async {
    if (await CommonWidget().checkInternetConnection()) {
      showLoader(context!);
      var apiResponse = await QuizRequest().quizList();
      closeLoader(context!);
      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse.body);
        var status = jsonData["status"];
        if (status == true) {
          quizListResponse = QuizListResponse.fromJson(json.decode(apiResponse.body));
          debugPrint("quizListResponse..$quizListResponse");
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


  // quiz store api
  void quizStoreApi(Map dataValue, VoidCallback success) async {
    if (await CommonWidget().checkInternetConnection()) {
      showLoader(context!);
      var apiResponse = await QuizRequest().quizStore(dataValue);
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
}

