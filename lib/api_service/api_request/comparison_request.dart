import 'dart:async';
import 'package:flutter/material.dart';
import '../api_urls.dart';
import 'package:http/http.dart';

class ComparisonRequest{

  Future<Response?>? aiCarCompare(Map bodyMap) async {
    var url = Uri.parse(ApiUrl.baseUrl + ApiUrl.aiCarCompare);
    try {
      var apiResult = await post(url,body:bodyMap).timeout(const Duration(minutes: 2));
      debugPrint("ApiUrl-- $url -- apiResult-- ${apiResult.body}");
      return apiResult;
    } on TimeoutException {
      return null;
    } catch (e) {
      return null;
    }
  }

}