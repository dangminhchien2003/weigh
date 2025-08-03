class WeighingSlipDetailModel {
  List<LstTruck>? lstTruck;
  int? isPrint;
  int? isSift;
  String? timeStart;
  String? timeEnd;
  String? updatedTime;
  String? created;
  String? documentId;
  AccountUu? accountUu;
  AccountUu? accountUpdateUu;
  StorageTemporaryUu? storageTemporaryUu;
  String? description;
  List<Null>? path;
  QualityUu? qualityUu;
  int? weightTotal;
  int? weightBdmt;
  int? weightMon;
  int? weigth1;
  int? weigth2;
  int? drynessAvg;
  String? customerName;
  int? scalesType;
  int? transportType;
  SpecificationsUu? specificationsUu;
  BatchsUu? batchsUu;
  ProductTypeUu? productTypeUu;
  PricetagUu? pricetagUu;
  int? isBatch;
  String? port;
  FromUu? fromUu;
  FromUu? toUu;
  int? moneyTotal;
  int? currentShift;
  String? qlkConfirmTime;
  ScalesStationUu? scalesStationUu;
  WeightSessionUu? weightSessionUu;
  int? status;
  String? code;
  int? countWs;
  int? state;
  String? uuid;

  WeighingSlipDetailModel(
      {this.lstTruck,
      this.isPrint,
      this.isSift,
      this.timeStart,
      this.timeEnd,
      this.updatedTime,
      this.created,
      this.documentId,
      this.accountUu,
      this.accountUpdateUu,
      this.storageTemporaryUu,
      this.description,
      this.path,
      this.qualityUu,
      this.weightTotal,
      this.weightBdmt,
      this.weightMon,
      this.weigth1,
      this.weigth2,
      this.drynessAvg,
      this.customerName,
      this.scalesType,
      this.transportType,
      this.specificationsUu,
      this.batchsUu,
      this.productTypeUu,
      this.pricetagUu,
      this.isBatch,
      this.port,
      this.fromUu,
      this.toUu,
      this.moneyTotal,
      this.currentShift,
      this.qlkConfirmTime,
      this.scalesStationUu,
      this.weightSessionUu,
      this.status,
      this.code,
      this.countWs,
      this.state,
      this.uuid});

  WeighingSlipDetailModel.fromJson(Map<String, dynamic> json) {
    if (json['lstTruck'] != null) {
      lstTruck = <LstTruck>[];
      json['lstTruck'].forEach((v) {
        lstTruck!.add(LstTruck.fromJson(v));
      });
    }
    isPrint = json['isPrint'];
    isSift = json['isSift'];
    timeStart = json['timeStart'];
    timeEnd = json['timeEnd'];
    updatedTime = json['updatedTime'];
    created = json['created'];
    documentId = json['documentId'];
    accountUu = json['accountUu'] != null
        ? AccountUu.fromJson(json['accountUu'])
        : null;
    accountUpdateUu = json['accountUpdateUu'] != null
        ? AccountUu.fromJson(json['accountUpdateUu'])
        : null;
    storageTemporaryUu = json['storageTemporaryUu'];
    description = json['description'];

    qualityUu = json['qualityUu'] != null
        ? QualityUu.fromJson(json['qualityUu'])
        : null;
    weightTotal = json['weightTotal'];
    weightBdmt = json['weightBdmt'];
    weightMon = json['weightMon'];
    weigth1 = json['weigth1'];
    weigth2 = json['weigth2'];
    drynessAvg = json['drynessAvg'];
    customerName = json['customerName'];
    scalesType = json['scalesType'];
    transportType = json['transportType'];
    specificationsUu = json['specificationsUu'] != null
        ? SpecificationsUu.fromJson(json['specificationsUu'])
        : null;
    batchsUu =
        json['batchsUu'] != null ? BatchsUu.fromJson(json['batchsUu']) : null;
    productTypeUu = json['productTypeUu'] != null
        ? ProductTypeUu.fromJson(json['productTypeUu'])
        : null;
    pricetagUu = json['pricetagUu'];
    isBatch = json['isBatch'];
    port = json['port'];
    fromUu = json['fromUu'] != null ? FromUu.fromJson(json['fromUu']) : null;
    toUu = json['toUu'] != null ? FromUu.fromJson(json['toUu']) : null;
    moneyTotal = json['moneyTotal'];
    currentShift = json['currentShift'];
    qlkConfirmTime = json['qlkConfirmTime'];
    scalesStationUu = json['scalesStationUu'] != null
        ? ScalesStationUu.fromJson(json['scalesStationUu'])
        : null;
    weightSessionUu = json['weightSessionUu'];
    status = json['status'];
    code = json['code'];
    countWs = json['countWs'];
    state = json['state'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (lstTruck != null) {
      data['lstTruck'] = lstTruck!.map((v) => v.toJson()).toList();
    }
    data['isPrint'] = isPrint;
    data['isSift'] = isSift;
    data['timeStart'] = timeStart;
    data['timeEnd'] = timeEnd;
    data['updatedTime'] = updatedTime;
    data['created'] = created;
    data['documentId'] = documentId;
    if (accountUu != null) {
      data['accountUu'] = accountUu!.toJson();
    }
    if (accountUpdateUu != null) {
      data['accountUpdateUu'] = accountUpdateUu!.toJson();
    }
    data['storageTemporaryUu'] = storageTemporaryUu;
    data['description'] = description;

    if (qualityUu != null) {
      data['qualityUu'] = qualityUu!.toJson();
    }
    data['weightTotal'] = weightTotal;
    data['weightBdmt'] = weightBdmt;
    data['weightMon'] = weightMon;
    data['weigth1'] = weigth1;
    data['weigth2'] = weigth2;
    data['drynessAvg'] = drynessAvg;
    data['customerName'] = customerName;
    data['scalesType'] = scalesType;
    data['transportType'] = transportType;
    if (specificationsUu != null) {
      data['specificationsUu'] = specificationsUu!.toJson();
    }
    if (batchsUu != null) {
      data['batchsUu'] = batchsUu!.toJson();
    }
    if (productTypeUu != null) {
      data['productTypeUu'] = productTypeUu!.toJson();
    }
    data['pricetagUu'] = pricetagUu;
    data['isBatch'] = isBatch;
    data['port'] = port;
    if (fromUu != null) {
      data['fromUu'] = fromUu!.toJson();
    }
    if (toUu != null) {
      data['toUu'] = toUu!.toJson();
    }
    data['moneyTotal'] = moneyTotal;
    data['currentShift'] = currentShift;
    data['qlkConfirmTime'] = qlkConfirmTime;
    if (scalesStationUu != null) {
      data['scalesStationUu'] = scalesStationUu!.toJson();
    }
    data['weightSessionUu'] = weightSessionUu;
    data['status'] = status;
    data['code'] = code;
    data['countWs'] = countWs;
    data['state'] = state;
    data['uuid'] = uuid;
    return data;
  }
}

class LstTruck {
  String? code;
  String? licensePalate;
  int? status;
  String? uuid;

  LstTruck({this.code, this.licensePalate, this.status, this.uuid});

  LstTruck.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    licensePalate = json['licensePalate'];
    status = json['status'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['licensePalate'] = licensePalate;
    data['status'] = status;
    data['uuid'] = uuid;
    return data;
  }
}

class AccountUu {
  String? username;
  int? status;
  String? uuid;

  AccountUu({this.username, this.status, this.uuid});

  AccountUu.fromJson(Map<String, dynamic> json) {
    username = json['username'];
    status = json['status'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['username'] = username;
    data['status'] = status;
    data['uuid'] = uuid;
    return data;
  }
}

class StorageTemporaryUu {
  ParentUu? parentUu;
  String? uuid;
  String? code;
  String? name;

  StorageTemporaryUu({this.parentUu, this.uuid, this.code, this.name});

  StorageTemporaryUu.fromJson(Map<String, dynamic> json) {
    parentUu =
        json['parentUu'] != null ? ParentUu.fromJson(json['parentUu']) : null;
    uuid = json['uuid'];
    code = json['code'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (parentUu != null) {
      data['parentUu'] = parentUu!.toJson();
    }
    data['uuid'] = uuid;
    data['code'] = code;
    data['name'] = name;
    return data;
  }
}

class QualityUu {
  String? name;
  int? status;
  String? uuid;

  QualityUu({this.name, this.status, this.uuid});

  QualityUu.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    status = json['status'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['name'] = name;
    data['status'] = status;
    data['uuid'] = uuid;
    return data;
  }
}

class SpecificationsUu {
  String? name;
  int? status;
  QualityUu? qualityUu;
  String? uuid;

  SpecificationsUu({this.name, this.status, this.qualityUu, this.uuid});

  SpecificationsUu.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    status = json['status'];
    qualityUu = json['qualityUu'] != null
        ? new QualityUu.fromJson(json['qualityUu'])
        : null;
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['name'] = name;
    data['status'] = status;
    if (qualityUu != null) {
      data['qualityUu'] = qualityUu!.toJson();
    }
    data['uuid'] = uuid;
    return data;
  }
}

class BatchsUu {
  String? uuid;
  String? name;
  LstTruck? shipUu;
  LstTruck? shipOutUu;
  int? isShip;
  int? weightIntent;
  String? timeIntend;

  BatchsUu(
      {this.uuid,
      this.name,
      this.shipUu,
      this.shipOutUu,
      this.isShip,
      this.weightIntent,
      this.timeIntend});

  BatchsUu.fromJson(Map<String, dynamic> json) {
    uuid = json['uuid'];
    name = json['name'];
    shipUu = json['shipUu'];
    shipOutUu = json['shipOutUu'];
    isShip = json['isShip'];
    weightIntent = json['weightIntent'];
    timeIntend = json['timeIntend'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['uuid'] = uuid;
    data['name'] = name;
    data['shipUu'] = shipUu;
    data['shipOutUu'] = shipOutUu;
    data['isShip'] = isShip;
    data['weightIntent'] = weightIntent;
    data['timeIntend'] = timeIntend;
    return data;
  }
}

class ProductTypeUu {
  String? code;
  String? name;
  int? status;
  int? type;
  String? uuid;

  ProductTypeUu({this.code, this.name, this.status, this.type, this.uuid});

  ProductTypeUu.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    name = json['name'];
    status = json['status'];
    type = json['type'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    data['name'] = this.name;
    data['status'] = this.status;
    data['type'] = this.type;
    data['uuid'] = this.uuid;
    return data;
  }
}

class FromUu {
  ParentUu? parentUu;
  String? uuid;
  String? code;
  String? name;

  FromUu({this.parentUu, this.uuid, this.code, this.name});

  FromUu.fromJson(Map<String, dynamic> json) {
    parentUu =
        json['parentUu'] != null ? ParentUu.fromJson(json['parentUu']) : null;
    uuid = json['uuid'];
    code = json['code'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.parentUu != null) {
      data['parentUu'] = this.parentUu!.toJson();
    }
    data['uuid'] = this.uuid;
    data['code'] = this.code;
    data['name'] = this.name;
    return data;
  }
}

class ParentUu {
  String? uuid;
  String? code;
  String? name;

  ParentUu({this.uuid, this.code, this.name});

  ParentUu.fromJson(Map<String, dynamic> json) {
    uuid = json['uuid'];
    code = json['code'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['uuid'] = uuid;
    data['code'] = code;
    data['name'] = name;
    return data;
  }
}

class ScalesStationUu {
  String? code;
  String? name;
  int? status;
  Null? warehouseUu;
  String? uuid;

  ScalesStationUu(
      {this.code, this.name, this.status, this.warehouseUu, this.uuid});

  ScalesStationUu.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    name = json['name'];
    status = json['status'];
    warehouseUu = json['warehouseUu'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = code;
    data['name'] = name;
    data['status'] = status;
    data['warehouseUu'] = warehouseUu;
    data['uuid'] = uuid;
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

class WeightSessionUu {
  LstTruck? truckUu;
  int? status;
  String? code;
  String? uuid;

  WeightSessionUu({this.truckUu, this.status, this.code, this.uuid});

  WeightSessionUu.fromJson(Map<String, dynamic> json) {
    truckUu =
        json['truckUu'] != null ? LstTruck.fromJson(json['truckUu']) : null;
    status = json['status'];
    code = json['code'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (truckUu != null) {
      data['truckUu'] = truckUu!.toJson();
    }
    data['status'] = status;
    data['code'] = code;
    data['uuid'] = uuid;
    return data;
  }
}

class PricetagUu {
  String? code;
  int? amount;
  int? status;
  String? uuid;

  PricetagUu({this.code, this.amount, this.status, this.uuid});

  PricetagUu.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    amount = json['amount'];
    status = json['status'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['amount'] = amount;
    data['status'] = status;
    data['uuid'] = uuid;
    return data;
  }
}
