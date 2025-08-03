import 'dart:async';
import 'dart:convert';
import 'package:app_flutter/Global/Constant.dart';
import 'package:app_flutter/Model/RFID/RFIDModel.dart';
import 'package:app_flutter/Model/Truck/TruckModel.dart';
import 'package:app_flutter/Services/APICaller.dart';
import 'package:app_flutter/Utils/Utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class Rfidcontroller extends GetxController with GetTickerProviderStateMixin {
  late TabController tabController;
  DateTime timeNow = DateTime.now();
  RxBool isLoading = false.obs;
  RxBool isShowOverview = false.obs;
  RxBool isChecked = false.obs;
  String uuid = '';

  RxList<RFIDModel> rfidList = RxList<RFIDModel>();

  final RxBool isExpanded = false.obs;
  Timer? _debounce;
  TextEditingController textSearch = TextEditingController();
  int totalCount = 0;
  int page = 0;
  int pageSize = 20;
  int totalPage = 0;

  // Filter
  RxBool isSearchLoading = false.obs;
  RxList<TruckModel> searchList = RxList<TruckModel>();

  RxList<String> selectList = RxList<String>();

  //
  RxList<RFIDModel> searchRFIDList = RxList<RFIDModel>();
  TextEditingController textSearchrfid = TextEditingController();
  RxList<String> selectrfid = RxList<String>();

  ScrollController scrollController = ScrollController();
  String uuidUser = '';
  RxBool isRfidLoading = false.obs;

  RxString selectedStatus = ''.obs;

  @override
  void onInit() async {
    tabController = TabController(length: 4, vsync: this);
    // uuid = Get.parameters['id']!;
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        if (totalPage > page) {
          page++;
          GetRFIDList();
        }
      }
    });

    await GetRFIDList();
  }

  @override
  void onClose() {
    print('on close second');
    tabController.dispose();
    super.onClose();
  }

  onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 700), () {
      refreshData();
    });
  }

  onSearchChangedRFID() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 700), () {
      GetRFIDList();
    });
  }

  refreshData() async {
    page = 1;
    rfidList.clear();
    await GetRFIDList();
  }

  GetRFIDList() async {
    try {
      String formattedTime = DateFormat('MM/dd/yyyy HH:mm:ss').format(timeNow);
      if (page == 1) {
        isRfidLoading.value = true;
      }

      var param = {
        "keyCert":
            Utils.generateMd5(Constant.NEXT_PUBLIC_KEY_CERT + formattedTime),
        "time": formattedTime,
        "pageSize": pageSize,
        "page": page,
        "keyword": textSearch.text,
        "status": selectedStatus.value.isNotEmpty
            ? int.tryParse(selectedStatus.value)
            : null,
        "typeFind": 2,
      };

      var data =
          await APICaller.getInstance().post('v1/Truck/get-list-truck', param);

      if (data != null && data is Map) {
        if (data.containsKey('pagination') && data['pagination'] != null) {
          totalCount = data['pagination']['totalCount'] ?? 0;
          totalPage = data['pagination']['totalPage'] ?? 0;
        } else {
          totalCount = 0;
          totalPage = 0;
        }

        if (data.containsKey('items') && data['items'] != null) {
          List<dynamic> list = data['items'];
          var listItem =
              list.map((dynamic json) => RFIDModel.fromJson(json)).toList();
          rfidList.addAll(listItem.take(10).toList());
        }

        if (page == 1) {
          isRfidLoading.value = false;
        }
      } else {
        isRfidLoading.value = false;
        Utils.showSnackBar(
            title: 'notification'.tr, message: "Dữ liệu trả về null");
      }

      // print(jsonEncode(truckList));
    } catch (e) {
      Utils.showSnackBar(title: 'notification'.tr, message: '$e');
      isRfidLoading.value = false;
    }
  }
}
