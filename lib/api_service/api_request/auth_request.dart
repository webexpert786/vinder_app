import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import '../api_urls.dart';
import 'package:http/http.dart';

class AuthRequest {
  Future<Response?>? register(Map bodyMap) async {
    var url = Uri.parse(ApiUrl.baseUrl + ApiUrl.userRegister);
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