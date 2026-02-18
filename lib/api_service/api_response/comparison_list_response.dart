class ComparisonListResponse {
  bool? status;
  int? code;
  String? message;
  List<Result>? result;

  ComparisonListResponse({this.status, this.code, this.message, this.result});

  ComparisonListResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    if (json['result'] != null) {
      result = <Result>[];
      json['result'].forEach((v) {
        result!.add(Result.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['code'] = code;
    data['message'] = message;
    if (result != null) {
      data['result'] = result!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Result {
  int? id;
  int? uniqueId;
  int? vehicleId;
  int? userId;
  String? stockName;
  String? model;
  int? makeId;
  dynamic customMake;
  String? color;
  String? price;
  String? salePrice;
  String? year;
  String? mileage;
  String? about;
  String? moreFeatures;
  String? ocrRawText;
  String? isOcr;
  String? status;
  List<Pics>? pics;
  dynamic mainpic;
  Pics? windowSticker;
  int? compatibility;

  Result(
      {this.id,
        this.uniqueId,
        this.vehicleId,
        this.userId,
        this.stockName,
        this.model,
        this.makeId,
        this.customMake,
        this.color,
        this.price,
        this.salePrice,
        this.year,
        this.mileage,
        this.about,
        this.moreFeatures,
        this.ocrRawText,
        this.isOcr,
        this.status,
        this.pics,
        this.mainpic,
        this.windowSticker,
        this.compatibility});

  Result.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uniqueId = json['unique_id'];
    vehicleId = json['vehicle_id'];
    userId = json['user_id'];
    stockName = json['stock_name'];
    model = json['model'];
    makeId = json['make_id'];
    customMake = json['custom_make'];
    color = json['color'];
    price = json['price'];
    salePrice = json['sale_price'];
    year = json['year'];
    mileage = json['mileage'];
    about = json['about'];
    moreFeatures = json['more_features'];
    ocrRawText = json['ocr_raw_text'];
    isOcr = json['is_ocr'];
    status = json['status'];
    if (json['pics'] != null) {
      pics = <Pics>[];
      json['pics'].forEach((v) {
        pics!.add(Pics.fromJson(v));
      });
    }
    mainpic = json['mainpic'];
    windowSticker = json['window_sticker'] != null
        ? Pics.fromJson(json['window_sticker'])
        : null;
    compatibility = json['compatibility'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['unique_id'] = uniqueId;
    data['vehicle_id'] = vehicleId;
    data['user_id'] = userId;
    data['stock_name'] = stockName;
    data['model'] = model;
    data['make_id'] = makeId;
    data['custom_make'] = customMake;
    data['color'] = color;
    data['price'] = price;
    data['sale_price'] = salePrice;
    data['year'] = year;
    data['mileage'] = mileage;
    data['about'] = about;
    data['more_features'] = moreFeatures;
    data['ocr_raw_text'] = ocrRawText;
    data['is_ocr'] = isOcr;
    data['status'] = status;
    if (pics != null) {
      data['pics'] = pics!.map((v) => v.toJson()).toList();
    }
    data['mainpic'] = mainpic;
    if (windowSticker != null) {
      data['window_sticker'] = windowSticker!.toJson();
    }
    data['compatibility'] = compatibility;
    return data;
  }
}

class Pics {
  String? url;
  String? mimeType;
  int? uniqueId;

  Pics({this.url, this.mimeType, this.uniqueId});

  Pics.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    mimeType = json['mime_type'];
    uniqueId = json['unique_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['url'] = url;
    data['mime_type'] = mimeType;
    data['unique_id'] = uniqueId;
    return data;
  }
}