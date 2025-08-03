class TruckModel {
  int? minWeight;
  int? maxWeight;
  int? lastWeight;
  String? description;
  String? created;
  String? updatedTime;
  ManagerUu? managerUu;
  List<Rfid>? rfid;
  String? trucktype;
  int? ownerType;
  String? code;
  String? licensePalate;
  int? status;
  String? uuid;

  TruckModel(
      {this.minWeight,
      this.maxWeight,
      this.lastWeight,
      this.description,
      this.created,
      this.updatedTime,
      this.managerUu,
      this.rfid,
      this.trucktype,
      this.ownerType,
      this.code,
      this.licensePalate,
      this.status,
      this.uuid});

  TruckModel.fromJson(Map<String, dynamic> json) {
    minWeight = json['minWeight'];
    maxWeight = json['maxWeight'];
    lastWeight = json['lastWeight'];
    description = json['description'];
    created = json['created'];
    updatedTime = json['updatedTime'];
    if (this.managerUu != null) {
      json['managerUu'] = this.managerUu!.toJson();
    }
    if (json['rfid'] != null) {
      rfid = <Rfid>[];
      json['rfid'].forEach((v) {
        rfid!.add(Rfid.fromJson(v));
      });
    }
    trucktype = json['trucktype'];
    ownerType = json['ownerType'];
    code = json['code'];
    licensePalate = json['licensePalate'];
    status = json['status'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['minWeight'] = minWeight;
    data['maxWeight'] = maxWeight;
    data['lastWeight'] = lastWeight;
    data['description'] = description;
    data['created'] = created;
    data['updatedTime'] = updatedTime;
    data['managerUu'] = managerUu;
    if (rfid != null) {
      data['rfid'] = rfid!.map((v) => v.toJson()).toList();
    }
    data['trucktype'] = trucktype;
    data['ownerType'] = ownerType;
    data['code'] = code;
    data['licensePalate'] = licensePalate;
    data['status'] = status;
    data['uuid'] = uuid;
    return data;
  }
}

class ManagerUu {
  String? code;
  String? fullName;
  String? provinceOwner;
  String? uuid;

  ManagerUu({this.code, this.fullName, this.provinceOwner, this.uuid});

  ManagerUu.fromJson(Map<String, dynamic> json) {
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

class Rfid {
  String? code;
  int? status;
  String? uuid;

  Rfid({this.code, this.status, this.uuid});

  Rfid.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    status = json['status'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = code;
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
    final Map<String, dynamic> data = <String, dynamic>{};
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
