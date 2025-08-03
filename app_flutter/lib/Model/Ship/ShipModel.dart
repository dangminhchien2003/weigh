class Shipmodel {
  String? description;
  String? created;
  String? updatedTime;
  String? code;
  String? licensePalate;
  int? status;
  String? uuid;

  Shipmodel(
      {this.description,
      this.created,
      this.updatedTime,
      this.code,
      this.licensePalate,
      this.status,
      this.uuid});

  Shipmodel.fromJson(Map<String, dynamic> json) {
    description = json['description'];
    created = json['created'];
    updatedTime = json['updatedTime'];
    code = json['code'];
    licensePalate = json['licensePalate'];
    status = json['status'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['description'] = description;
    data['created'] = created;
    data['updatedTime'] = updatedTime;
    data['code'] = code;
    data['licensePalate'] = licensePalate;
    data['status'] = status;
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
