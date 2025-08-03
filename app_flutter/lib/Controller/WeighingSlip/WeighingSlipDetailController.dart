import 'dart:convert';
import 'dart:math';
import 'package:app_flutter/Global/Constant.dart';
import 'package:app_flutter/Model/WeighingSlipModel/WeighingSlipDetailModel.dart';
import 'package:app_flutter/Model/WeighingSlipModel/WeighingSlipModel.dart';
import 'package:app_flutter/Services/APICaller.dart';
import 'package:app_flutter/Utils/Utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class WeighingSlipDetailController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  DateTime timeNow = DateTime.now();
  RxBool isLoading = true.obs;
  String uuid = '';
  WeighingSlipDetailModel weighingSlipDetailModel = WeighingSlipDetailModel();

  @override
  void onInit() async {
    tabController = TabController(length: 1, vsync: this);
    uuid = Get.parameters['uuid']!;
    await getDetail();
    isLoading.value = false;
    super.onInit();
  }

  @override
  void onClose() {
    print('on close second');
    super.onClose();
  }

  getDetail() async {
    String formattedTime = DateFormat('MM/dd/yyyy HH:mm:ss').format(timeNow);
    var param = {
      "keyCert":
          Utils.generateMd5(Constant.NEXT_PUBLIC_KEY_CERT + formattedTime),
      "time": formattedTime,
      "uuid": uuid
    };
    try {
      var response = await APICaller.getInstance()
          .post('v1/BatchBill/detail-batchbill', param);
      if (response != null) {
        weighingSlipDetailModel =
            WeighingSlipDetailModel.fromJson(response['data']);
      }
      print(jsonEncode('dấdsdsds: $response'));
    } catch (e) {
      Utils.showSnackBar(title: 'notification'.tr, message: '$e');
    }
  }
}
