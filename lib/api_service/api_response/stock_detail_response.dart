class StockDetailResponse {
  bool? status;
  int? code;
  String? message;
  StockDetailResult? result;

  StockDetailResponse({this.status, this.code, this.message, this.result});

  StockDetailResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    result =
    json['result'] != null ? StockDetailResult.fromJson(json['result']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['code'] = code;
    data['message'] = message;
    if (result != null) {
      data['result'] = result!.toJson();
    }
    return data;
  }
}

class StockDetailResult {
  int? id;
  int? uniqueId;
  dynamic vehicleId;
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
  List<StockPics>? pics;
  dynamic mainpic;
  StockPics? windowSticker;
  Make? make;
  List<StockFeatures>? stockFeatures;
  Dealer? dealer;

  StockDetailResult(
      {this.uniqueId,
        this.id,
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
        this.make,
        this.stockFeatures,
        this.dealer
      });

  StockDetailResult.fromJson(Map<String, dynamic> json) {
    uniqueId = json['unique_id'];
    id = json['id'];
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
      pics = <StockPics>[];
      json['pics'].forEach((v) {
        pics!.add(StockPics.fromJson(v));
      });
    }
    mainpic = json['mainpic'];
    windowSticker = json['window_sticker'] != null
        ? StockPics.fromJson(json['window_sticker'])
        : null;
    make = json['make'] != null ? Make.fromJson(json['make']) : null;
    if (json['stock_features'] != null) {
      stockFeatures = <StockFeatures>[];
      json['stock_features'].forEach((v) {
        stockFeatures!.add(StockFeatures.fromJson(v));
      });
    }
    dealer = json['user'] != null ? Dealer.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['unique_id'] = uniqueId;
    data['id'] = id;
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
    if (make != null) {
      data['make'] = make!.toJson();
    }
    if (stockFeatures != null) {
      data['stock_features'] =
          stockFeatures!.map((v) => v.toJson()).toList();
    }
    if (dealer != null) {
      data['user'] = dealer!.toJson();
    }
    return data;
  }
}

class StockPics {
  String? url;
  String? mimeType;
  int? uniqueId;

  StockPics({this.url, this.mimeType, this.uniqueId});

  StockPics.fromJson(Map<String, dynamic> json) {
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

class Make {
  int? id;
  int? uniqueId;
  String? title;
  String? status;

  Make({this.id, this.uniqueId, this.title, this.status});

  Make.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uniqueId = json['unique_id'];
    title = json['title'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['unique_id'] = uniqueId;
    data['title'] = title;
    data['status'] = status;
    return data;
  }
}

class StockFeatures {
  int? id;
  int? uniqueId;
  int? stockId;
  int? featureId;
  Feature? feature;

  StockFeatures(
      {this.id, this.uniqueId, this.stockId, this.featureId, this.feature});

  StockFeatures.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uniqueId = json['unique_id'];
    stockId = json['stock_id'];
    featureId = json['feature_id'];
    feature =
    json['feature'] != null ? Feature.fromJson(json['feature']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['unique_id'] = uniqueId;
    data['stock_id'] = stockId;
    data['feature_id'] = featureId;
    if (feature != null) {
      data['feature'] = feature!.toJson();
    }
    return data;
  }
}

class Feature {
  int? id;
  int? uniqueId;
  String? title;
  String? description;
  String? status;
  dynamic image;

  Feature(
      {this.id,
        this.uniqueId,
        this.title,
        this.description,
        this.status,
        this.image});

  Feature.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uniqueId = json['unique_id'];
    title = json['title'];
    description = json['description'];
    status = json['status'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['unique_id'] = uniqueId;
    data['title'] = title;
    data['description'] = description;
    data['status'] = status;
    data['image'] = image;
    return data;
  }
}

class Dealer {
  int? id;
  int? uniqueId;
  String? name;
  String? email;
  dynamic countryCode;
  dynamic countryIso;
  String? mobile;
  dynamic emailVerifiedAt;
  dynamic lat;
  dynamic long;
  String? address;
  String? fullAddress;
  String? ip;
  dynamic country;
  dynamic city;
  dynamic state;
  dynamic pincode;
  int? roleId;
  dynamic currencyId;
  String? status;
  dynamic googleId;
  dynamic appleId;
  dynamic facebookId;
  String? socialType;
  String? loginTime;
  dynamic logoutTime;
  int? loginStatus;
  String? notificationStatus;
  int? isSubscribed;
  int? stockPermission;
  dynamic stripeCustomerId;
  String? qrCode;
  String? deviceType;
  dynamic deviceId;
  DealerImage? image;

  Dealer(
      {this.id,
        this.uniqueId,
        this.name,
        this.email,
        this.countryCode,
        this.countryIso,
        this.mobile,
        this.emailVerifiedAt,
        this.lat,
        this.long,
        this.address,
        this.fullAddress,
        this.ip,
        this.country,
        this.city,
        this.state,
        this.pincode,
        this.roleId,
        this.currencyId,
        this.status,
        this.googleId,
        this.appleId,
        this.facebookId,
        this.socialType,
        this.loginTime,
        this.logoutTime,
        this.loginStatus,
        this.notificationStatus,
        this.isSubscribed,
        this.stockPermission,
        this.stripeCustomerId,
        this.qrCode,
        this.deviceType,
        this.deviceId,
        this.image});

  Dealer.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uniqueId = json['unique_id'];
    name = json['name'];
    email = json['email'];
    countryCode = json['country_code'];
    countryIso = json['country_iso'];
    mobile = json['mobile'];
    emailVerifiedAt = json['email_verified_at'];
    lat = json['lat'];
    long = json['long'];
    address = json['address'];
    fullAddress = json['full_address'];
    ip = json['ip'];
    country = json['country'];
    city = json['city'];
    state = json['state'];
    pincode = json['pincode'];
    roleId = json['role_id'];
    currencyId = json['currency_id'];
    status = json['status'];
    googleId = json['google_id'];
    appleId = json['apple_id'];
    facebookId = json['facebook_id'];
    socialType = json['social_type'];
    loginTime = json['login_time'];
    logoutTime = json['logout_time'];
    loginStatus = json['login_status'];
    notificationStatus = json['notification_status'];
    isSubscribed = json['is_subscribed'];
    stockPermission = json['stock_permission'];
    stripeCustomerId = json['stripe_customer_id'];
    qrCode = json['qr_code'];
    deviceType = json['device_type'];
    deviceId = json['device_id'];
    image = json['image'] != null ? DealerImage.fromJson(json['image']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['unique_id'] = uniqueId;
    data['name'] = name;
    data['email'] = email;
    data['country_code'] = countryCode;
    data['country_iso'] = countryIso;
    data['mobile'] = mobile;
    data['email_verified_at'] = emailVerifiedAt;
    data['lat'] = lat;
    data['long'] = long;
    data['address'] = address;
    data['full_address'] = fullAddress;
    data['ip'] = ip;
    data['country'] = country;
    data['city'] = city;
    data['state'] = state;
    data['pincode'] = pincode;
    data['role_id'] = roleId;
    data['currency_id'] = currencyId;
    data['status'] = status;
    data['google_id'] = googleId;
    data['apple_id'] = appleId;
    data['facebook_id'] = facebookId;
    data['social_type'] = socialType;
    data['login_time'] = loginTime;
    data['logout_time'] = logoutTime;
    data['login_status'] = loginStatus;
    data['notification_status'] = notificationStatus;
    data['is_subscribed'] = isSubscribed;
    data['stock_permission'] = stockPermission;
    data['stripe_customer_id'] = stripeCustomerId;
    data['qr_code'] = qrCode;
    data['device_type'] = deviceType;
    data['device_id'] = deviceId;
    if (image != null) {
      data['image'] = image!.toJson();
    }
    return data;
  }
}

class DealerImage {
  String? url;
  int? uniqueId;

  DealerImage({this.url, this.uniqueId});

  DealerImage.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    uniqueId = json['unique_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['url'] = url;
    data['unique_id'] = uniqueId;
    return data;
  }
}