class RFIDModel {
  String? code;
  int? status;
  String? uuid;
  String? decription;
  RFIDModel({this.code, this.status, this.uuid, this.decription});

  RFIDModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    status = json['status'];
    uuid = json['uuid'];
    decription = json['decription'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['code'] = code;
    data['status'] = status;
    data['uuid'] = uuid;
    data['decription'] = decription;
    return data;
  }
}

class Pagination {
  int? totalCount;
  int? totalPage;

  Pagination({this.totalCount, this.totalPage});

  Pagination.fromJson(Map<String, dynamic> json) {
    totalCount = json['totalCount'];
    totalPage = json['totalPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['totalCount'] = totalCount;
    data['totalPage'] = totalPage;
    return data;
  }
}

class Error {
  int? code;
  String? message;

  Error({this.code, this.message});

  Error.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['code'] = code;
    data['message'] = message;
    return data;
  }
}
