import 'dart:async';
import 'dart:convert';
import 'package:app_flutter/Global/Constant.dart';
import 'package:app_flutter/Model/WeighingSlipModel/WeighingSlipModel.dart';
import 'package:app_flutter/Services/APICaller.dart';
import 'package:app_flutter/Utils/Utils.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class Weighingslipcontroller extends GetxController {
  RxBool isOTP = false.obs;
  RxBool isExpanded = false.obs;
  RxList<bool> isExpandedList = RxList.filled(3, false);
  DateTime timeNow = DateTime.now();
  RxBool isLoading = true.obs;
  Timer? _debounce;
  TextEditingController textSearch = TextEditingController();
  int totalCount = 0;
  int page = 1;
  int pageSize = 15;
  int totalPage = 0;
  RxList<WeighingSlipModel> WeighingSlipList = RxList<WeighingSlipModel>();
  RxList<ProductTypeUu> productTypeUu = RxList<ProductTypeUu>();
  RxBool isWeighingSlipLoading = false.obs;
  ScrollController scrollController = ScrollController();
  String uuidUser = '';

  // Filter
  RxList<String> teamSelectList = RxList<String>();
  TextEditingController textSearchTeam = TextEditingController();
  RxBool isCategoryLoading = false.obs;
  RxList<Category> teamList = RxList<Category>();

  RxList<String> regencySelectList = RxList<String>();
  TextEditingController textSearchRegency = TextEditingController();
  RxList<Category> regencyList = RxList<Category>();

  @override
  void onInit() async {
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        if (totalPage > page) {
          page++;
          getWeighingSlip();
        }
      }
    });
    uuidUser = await Utils.getStringValueWithKey(Constant.UUID_USER);
    await getWeighingSlip();
    isLoading.value = false;
    super.onInit();
  }

  @override
  void onClose() {
    print('on close second');
    super.onClose();
  }

  refreshData() async {
    page = 1;
    WeighingSlipList.clear();
    await getWeighingSlip();
  }

  onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      refreshData();
    });
  }

  getWeighingSlip() async {
    try {
      String formattedTime = DateFormat('MM/dd/yyyy HH:mm:ss').format(timeNow);
      if (page == 1) {
        isWeighingSlipLoading.value = true;
      }
      var param = {
        "keyCert":
            Utils.generateMd5(Constant.NEXT_PUBLIC_KEY_CERT + formattedTime),
        "time": formattedTime,
        "pageSize": pageSize,
        "page": page,
        "keyword": textSearch.text,
        "customerUuid": "",
        "isBatch": null,
        "isCreateBatch": null,
        "isDescending": 0,
        "isPaging": 1,
        "productTypeUuid": "",
        "qualityUuid": "",
        "scalesStationUuid": "",
        "scalesType": [],
        "shipUuid": "",
        "specificationsUuid": "",
        "state": [0, 1, 2, 3, 4, 5],
        "status": [2, 3, 4, 5, 6],
        "storageUuid": "",
        "timeEnd": "2024-11-21T23:59",
        "timeStart": "2024-11-21T00:00",
        "transportType": null,
        "typeCheckDay": 0,
        "typeFind": 2,
        "warehouseUuid": ""
      };

      var data = await APICaller.getInstance()
          .post('v1/BatchBill/get-list-bill', param);
      if (data != null) {
        totalCount = data['pagination']['totalCount'];
        totalPage = data['pagination']['totalPage'];
        List<dynamic> list = data['items'];
        var listItem = list
            .map((dynamic json) => WeighingSlipModel.fromJson(json))
            .toList();
        WeighingSlipList.addAll(listItem);
        print(jsonEncode(WeighingSlipList));
        if (page == 1) {
          isWeighingSlipLoading.value = false;
        }
      } else {
        isWeighingSlipLoading.value = false;
      }
    } catch (e) {
      Utils.showSnackBar(title: 'notification'.tr, message: '$e');
      isWeighingSlipLoading.value = false;
    }
  }
}
