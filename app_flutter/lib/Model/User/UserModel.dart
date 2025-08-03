class UserModel {
  String? code;
  String? fullName;
  String? provinceOwner;
  String? uuid;

  UserModel({this.code, this.fullName, this.provinceOwner, this.uuid});

  UserModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    fullName = json['fullName'];
    provinceOwner = json['provinceOwner'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['code'] = code;
    data['fullName'] = fullName;
    data['provinceOwner'] = provinceOwner;
    data['uuid'] = uuid;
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
