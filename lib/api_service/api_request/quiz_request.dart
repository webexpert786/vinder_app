import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import '../api_urls.dart';
import 'package:http/http.dart';

class QuizRequest {
  quizList() async {
    var url = Uri.parse(ApiUrl.baseUrl + ApiUrl.quiz);
    try {
      var apiResult = await get(url)
          .timeout(const Duration(minutes: 2));
      debugPrint("ApiUrl-- $url -- apiResult-- ${apiResult.body}");
      return apiResult;
    } on TimeoutException {
      return null;
    } catch (e) {
      return null;
    }
  }

  quizStore(Map bodyMap) async {
    var url = Uri.parse(ApiUrl.baseUrl + ApiUrl.quizStore);
    try {
      var apiResult = await post(url,
          body: jsonEncode(bodyMap),
          headers: {
            "Content-Type":"application/json"
          }
      )
          .timeout(const Duration(minutes: 2));
      debugPrint("ApiUrl-- $url -- apiResult-- ${apiResult.body}");
      return apiResult;
    } on TimeoutException catch (e){
      return null;
    } catch (e) {
      return null;
    }
  }
}