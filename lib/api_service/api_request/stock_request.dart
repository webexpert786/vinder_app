import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import '../api_urls.dart';
import 'package:http/http.dart';

class StockRequest {
  scanDealer(Map data) async {
    var url = Uri.parse(ApiUrl.baseUrl + ApiUrl.stock);
    try {
      var apiResult = await post(url,body: data)
          .timeout(const Duration(minutes: 2));
      debugPrint("ApiUrl-- $url -- apiResult-- ${apiResult.body}");
      return apiResult;
    } on TimeoutException {
      return null;
    } catch (e) {
      return null;
    }
  }

  stockInteractionStore(Map data) async {
    var url = Uri.parse(ApiUrl.baseUrl + ApiUrl.stockInteractionStore);
    try {
      var apiResult = await post(url,body: data).timeout(const Duration(minutes: 2));
      debugPrint("ApiUrl-- $url -- apiResult-- ${apiResult.body}");
      return apiResult;
    } on TimeoutException {
      return null;
    } catch (e) {
      return null;
    }
  }

  stockDetail(String stockId) async {
    var url = Uri.parse("${ApiUrl.baseUrl + ApiUrl.stock}/$stockId");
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

  leadsStore(Map data) async {
    var url = Uri.parse(ApiUrl.baseUrl + ApiUrl.leadsStore);
    try {
      var apiResult = await post(url,body: data)
          .timeout(const Duration(minutes: 2));
      debugPrint("ApiUrl-- $url -- apiResult-- ${apiResult.body}");
      return apiResult;
    } on TimeoutException {
      return null;
    } catch (e) {
      return null;
    }
  }

  stockShortlist(String deviceId,String type,String dealerId) async {
    var url = Uri.parse("${ApiUrl.baseUrl + ApiUrl.stockShortlist}?device_id=$deviceId&type=$type&dealer_id=$dealerId");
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

  stockSearch(Map data) async {
    var url = Uri.parse(ApiUrl.baseUrl + ApiUrl.stockSearch);
    try {
      var apiResult = await post(url,body:data).timeout(const Duration(minutes: 2));
      debugPrint("ApiUrl-- $url -- apiResult-- ${apiResult.body}");
      return apiResult;
    } on TimeoutException {
      return null;
    } catch (e) {
      return null;
    }
  }

  clearSearch(Map data) async {
    var url = Uri.parse(ApiUrl.baseUrl + ApiUrl.stockClearSearch);
    try {
      var apiResult = await post(url,body: data).timeout(const Duration(minutes: 2));
      debugPrint("ApiUrl-- $url -- apiResult-- ${apiResult.body}");
      return apiResult;
    } on TimeoutException {
      return null;
    } catch (e) {
      return null;
    }
  }


}