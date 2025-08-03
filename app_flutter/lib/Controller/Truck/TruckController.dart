import 'dart:async';
import 'dart:convert';
import 'package:app_flutter/Global/Constant.dart';
import 'package:app_flutter/Model/RFID/RFIDModel.dart';
import 'package:app_flutter/Model/Truck/TruckModel.dart';
import 'package:app_flutter/Model/User/UserModel.dart';
import 'package:app_flutter/Services/APICaller.dart';
import 'package:app_flutter/Utils/Utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class Truckcontroller extends GetxController with GetTickerProviderStateMixin {
  late TabController tabController;
  DateTime timeNow = DateTime.now();
  RxBool isLoading = false.obs;
  RxBool isShowOverview = false.obs;
  RxBool isChecked = false.obs;
  String uuid = '';
  RxList<TruckModel> truckList = RxList<TruckModel>();
  RxList<RFIDModel> rfidList = RxList<RFIDModel>();
  RxList<UserModel> userList = RxList<UserModel>();

  RxList<bool> checkedValues = <bool>[].obs;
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
  RxBool isTruckLoading = false.obs;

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
          getWeighingSlip();
        }
      }
    });
    await getWeighingSlip();
    await GetRFIDList();
    await GetUserList();
    isLoading.value = false;
    checkedValues.value = List<bool>.filled(rfidList.length, false);
    super.onInit();
  }

  @override
  void onClose() {
    print('on close second');
    tabController.dispose();
    super.onClose();
  }

  // Hàm tìm kiếm và lọc
  void searchAndFilterTrucks() {
    String keyword = textSearch.text.toLowerCase();
    String status = selectedStatus.value;

    // Lọc danh sách truck dựa trên từ khóa và trạng thái
    searchList.value = truckList.where((truck) {
      bool matchesKeyword = truck.code!.toLowerCase().contains(keyword);
      bool matchesStatus = status.isEmpty ||
          (status == 1 && truck.status == 1) ||
          (status == 0 && truck.status == 0);
      return matchesKeyword && matchesStatus;
    }).toList();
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
    truckList.clear();
    await getWeighingSlip();
  }

  GetRFIDList() async {
    rfidList.clear();
    try {
      String formattedTime = DateFormat('MM/dd/yyyy HH:mm:ss').format(timeNow);
      var param = {
        "keyCert":
            Utils.generateMd5(Constant.NEXT_PUBLIC_KEY_CERT + formattedTime),
        "time": formattedTime,
        "keyword": textSearchrfid.text,
        "page": page,
        "pageSize": pageSize,
        "status": 1,
        "isDescending": 0,
        "isPaging": 0,
        "typeFind": 0,
      };
      var data =
          await APICaller.getInstance().post('v1/Rfid/get-list-rfid', param);
      if (data != null) {
        List<dynamic> list = data['items'];
        var listItem =
            list.map((dynamic json) => RFIDModel.fromJson(json)).toList();
        rfidList.addAll(listItem.take(15).toList());

        // Khởi tạo trạng thái checkbox
        checkedValues.value = List<bool>.filled(rfidList.length, false);
      }
    } catch (e) {
      Utils.showSnackBar(title: 'notification'.tr, message: '$e');
    }
  }

  GetUserList() async {
    userList.clear();
    try {
      String formattedTime = DateFormat('MM/dd/yyyy HH:mm:ss').format(timeNow);
      var param = {
        "keyCert":
            Utils.generateMd5(Constant.NEXT_PUBLIC_KEY_CERT + formattedTime),
        "time": formattedTime,
        "keyword": "",
        "page": page,
        "pageSize": pageSize,
        "status": 1,
        "provinceIDOwer": "",
        "regencyUuid": "",
        "regencyUuidExclude": "",
        "isDescending": 0,
        "isPaging": 0,
        "typeFind": 0,
      };
      var data =
          await APICaller.getInstance().post('v1/User/get-list-user', param);
      if (data != null) {
        List<dynamic> list = data['items'];
        var listItem =
            list.map((dynamic json) => UserModel.fromJson(json)).toList();
        userList.addAll(listItem.take(10).toList());
      }
    } catch (e) {
      Utils.showSnackBar(title: 'notification'.tr, message: '$e');
    }
  }

  getWeighingSlip() async {
    try {
      String formattedTime = DateFormat('MM/dd/yyyy HH:mm:ss').format(timeNow);
      if (page == 1) {
        isTruckLoading.value = true;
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
              list.map((dynamic json) => TruckModel.fromJson(json)).toList();
          truckList.addAll(listItem.take(10).toList());
        }

        if (page == 1) {
          isTruckLoading.value = false;
        }
      } else {
        isTruckLoading.value = false;
        Utils.showSnackBar(
            title: 'notification'.tr, message: "Dữ liệu trả về null");
      }

      // print(jsonEncode(truckList));
    } catch (e) {
      Utils.showSnackBar(title: 'notification'.tr, message: '$e');
      isTruckLoading.value = false;
    }
  }
}
