class QuizListResponse {
  bool? status;
  int? code;
  String? message;
  List<QuizResult>? result;

  QuizListResponse({this.status, this.code, this.message, this.result});

  QuizListResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    if (json['result'] != null) {
      result = <QuizResult>[];
      json['result'].forEach((v) {
        result!.add(QuizResult.fromJson(v));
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

class QuizResult {
  int? id;
  int? uniqueId;
  int? orderId;
  String? question;
  String? status;
  List<Options>? options;

  QuizResult(
      {this.id,
        this.uniqueId,
        this.orderId,
        this.question,
        this.status,
        this.options});

  QuizResult.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uniqueId = json['unique_id'];
    orderId = json['order_id'];
    question = json['question'];
    status = json['status'];
    if (json['options'] != null) {
      options = <Options>[];
      json['options'].forEach((v) {
        options!.add(Options.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['unique_id'] = uniqueId;
    data['order_id'] = orderId;
    data['question'] = question;
    data['status'] = status;
    if (options != null) {
      data['options'] = options!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Options {
  int? id;
  int? quizId;
  String? option;
  String? status;

  Options({this.id, this.quizId, this.option, this.status});

  Options.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    quizId = json['quiz_id'];
    option = json['option'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['quiz_id'] = quizId;
    data['option'] = option;
    data['status'] = status;
    return data;
  }
}