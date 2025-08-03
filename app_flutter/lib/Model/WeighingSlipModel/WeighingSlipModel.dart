class WeighingSlipModel {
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
  QualityUu? qualityUu;
  int? weightTotal;
  int? weightBdmt;
  int? weigth1;
  int? weigth2;
  var drynessAvg;
  String? customerName;
  int? scalesType;
  int? transportType;
  SpecificationsUu? specificationsUu;
  BatchsUu? batchsUu;
  ProductTypeUu? productTypeUu;
  PricetagUu? pricetagUu;
  int? isBatch;
  String? port;
  StorageTemporaryUu? fromUu;
  StorageTemporaryUu? toUu;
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
  bool isSelect = false;

  WeighingSlipModel({
    this.lstTruck,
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
    this.qualityUu,
    this.weightTotal,
    this.weightBdmt,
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
    this.uuid,
  });

  WeighingSlipModel.fromJson(Map<String, dynamic> json) {
    if (json['lstTruck'] != null) {
      lstTruck = <LstTruck>[];
      json['lstTruck'].forEach((v) {
        lstTruck!.add(new LstTruck.fromJson(v));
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
        ? new AccountUu.fromJson(json['accountUu'])
        : null;
    accountUpdateUu = json['accountUpdateUu'] != null
        ? new AccountUu.fromJson(json['accountUpdateUu'])
        : null;
    storageTemporaryUu = json['storageTemporaryUu'] != null
        ? new StorageTemporaryUu.fromJson(json['storageTemporaryUu'])
        : null;
    description = json['description'];
    qualityUu = json['qualityUu'] != null
        ? new QualityUu.fromJson(json['qualityUu'])
        : null;
    weightTotal = json['weightTotal'];
    weightBdmt = json['weightBdmt'];
    weigth1 = json['weigth1'];
    weigth2 = json['weigth2'];
    drynessAvg = json['drynessAvg'];
    customerName = json['customerName'];
    scalesType = json['scalesType'];
    transportType = json['transportType'];
    specificationsUu = json['specificationsUu'] != null
        ? new SpecificationsUu.fromJson(json['specificationsUu'])
        : null;
    batchsUu = json['batchsUu'] != null
        ? new BatchsUu.fromJson(json['batchsUu'])
        : null;
    productTypeUu = json['productTypeUu'] != null
        ? new ProductTypeUu.fromJson(json['productTypeUu'])
        : null;
    pricetagUu = json['pricetagUu'] != null
        ? new PricetagUu.fromJson(json['pricetagUu'])
        : null;
    isBatch = json['isBatch'];
    port = json['port'];
    fromUu = json['fromUu'] != null
        ? new StorageTemporaryUu.fromJson(json['fromUu'])
        : null;
    toUu = json['toUu'] != null
        ? new StorageTemporaryUu.fromJson(json['toUu'])
        : null;
    moneyTotal = json['moneyTotal'];
    currentShift = json['currentShift'];
    qlkConfirmTime = json['qlkConfirmTime'];
    scalesStationUu = json['scalesStationUu'] != null
        ? new ScalesStationUu.fromJson(json['scalesStationUu'])
        : null;
    weightSessionUu = json['weightSessionUu'] != null
        ? new WeightSessionUu.fromJson(json['weightSessionUu'])
        : null;
    status = json['status'];
    code = json['code'];
    countWs = json['countWs'];
    state = json['state'];
    uuid = json['uuid'];
    isSelect = json['isSelect'] ?? false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.lstTruck != null) {
      data['lstTruck'] = this.lstTruck!.map((v) => v.toJson()).toList();
    }
    data['isPrint'] = this.isPrint;
    data['isSift'] = this.isSift;
    data['timeStart'] = this.timeStart;
    data['timeEnd'] = this.timeEnd;
    data['updatedTime'] = this.updatedTime;
    data['created'] = this.created;
    data['documentId'] = this.documentId;
    if (this.accountUu != null) {
      data['accountUu'] = this.accountUu!.toJson();
    }
    if (this.accountUpdateUu != null) {
      data['accountUpdateUu'] = this.accountUpdateUu!.toJson();
    }
    if (this.storageTemporaryUu != null) {
      data['storageTemporaryUu'] = this.storageTemporaryUu!.toJson();
    }
    data['description'] = this.description;
    if (this.qualityUu != null) {
      data['qualityUu'] = this.qualityUu!.toJson();
    }
    data['weightTotal'] = this.weightTotal;
    data['weightBdmt'] = this.weightBdmt;
    data['weigth1'] = this.weigth1;
    data['weigth2'] = this.weigth2;
    data['drynessAvg'] = this.drynessAvg;
    data['customerName'] = this.customerName;
    data['scalesType'] = this.scalesType;
    data['transportType'] = this.transportType;
    if (this.specificationsUu != null) {
      data['specificationsUu'] = this.specificationsUu!.toJson();
    }
    if (this.batchsUu != null) {
      data['batchsUu'] = this.batchsUu!.toJson();
    }
    if (this.productTypeUu != null) {
      data['productTypeUu'] = this.productTypeUu!.toJson();
    }
    if (this.pricetagUu != null) {
      data['pricetagUu'] = this.pricetagUu!.toJson();
    }
    data['isBatch'] = this.isBatch;
    data['port'] = this.port;
    if (this.fromUu != null) {
      data['fromUu'] = this.fromUu!.toJson();
    }
    if (this.toUu != null) {
      data['toUu'] = this.toUu!.toJson();
    }
    data['moneyTotal'] = this.moneyTotal;
    data['currentShift'] = this.currentShift;
    data['qlkConfirmTime'] = this.qlkConfirmTime;
    if (this.scalesStationUu != null) {
      data['scalesStationUu'] = this.scalesStationUu!.toJson();
    }
    if (this.weightSessionUu != null) {
      data['weightSessionUu'] = this.weightSessionUu!.toJson();
    }
    data['status'] = this.status;
    data['code'] = this.code;
    data['countWs'] = this.countWs;
    data['state'] = this.state;
    data['uuid'] = this.uuid;
    data['isSelect'] = this.isSelect;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    data['licensePalate'] = this.licensePalate;
    data['status'] = this.status;
    data['uuid'] = this.uuid;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['username'] = this.username;
    data['status'] = this.status;
    data['uuid'] = this.uuid;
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
    parentUu = json['parentUu'] != null
        ? new ParentUu.fromJson(json['parentUu'])
        : null;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uuid'] = this.uuid;
    data['code'] = this.code;
    data['name'] = this.name;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['status'] = this.status;
    data['uuid'] = this.uuid;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['status'] = this.status;
    if (this.qualityUu != null) {
      data['qualityUu'] = this.qualityUu!.toJson();
    }
    data['uuid'] = this.uuid;
    return data;
  }
}

class BatchsUu {
  String? uuid;
  String? ship;
  int? isShip;
  int? weightIntent;
  String? timeIntend;
  LstTruck? shipUu;
  LstTruck? shipOutUu;

  BatchsUu(
      {this.uuid,
      this.ship,
      this.isShip,
      this.weightIntent,
      this.timeIntend,
      this.shipUu,
      this.shipOutUu});

  BatchsUu.fromJson(Map<String, dynamic> json) {
    uuid = json['uuid'];
    ship = json['ship'];
    isShip = json['isShip'];
    weightIntent = json['weightIntent'];
    timeIntend = json['timeIntend'];
    shipUu =
        json['shipUu'] != null ? new LstTruck.fromJson(json['shipUu']) : null;
    shipOutUu = json['shipOutUu'] != null
        ? new LstTruck.fromJson(json['shipOutUu'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uuid'] = this.uuid;
    data['ship'] = this.ship;
    data['isShip'] = this.isShip;
    data['weightIntent'] = this.weightIntent;
    data['timeIntend'] = this.timeIntend;
    if (this.shipUu != null) {
      data['shipUu'] = this.shipUu!.toJson();
    }
    if (this.shipOutUu != null) {
      data['shipOutUu'] = this.shipOutUu!.toJson();
    }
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    data['amount'] = this.amount;
    data['status'] = this.status;
    data['uuid'] = this.uuid;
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
    data['code'] = this.code;
    data['name'] = this.name;
    data['status'] = this.status;
    data['warehouseUu'] = this.warehouseUu;
    data['uuid'] = this.uuid;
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
        json['truckUu'] != null ? new LstTruck.fromJson(json['truckUu']) : null;
    status = json['status'];
    code = json['code'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.truckUu != null) {
      data['truckUu'] = this.truckUu!.toJson();
    }
    data['status'] = this.status;
    data['code'] = this.code;
    data['uuid'] = this.uuid;
    return data;
  }
}
