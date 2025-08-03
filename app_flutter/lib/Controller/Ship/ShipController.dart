import 'dart:async';
import 'package:app_flutter/Global/Constant.dart';
import 'package:app_flutter/Model/Ship/ShipModel.dart';
import 'package:app_flutter/Services/APICaller.dart';
import 'package:app_flutter/Utils/Utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class Shipcontroller extends GetxController with GetTickerProviderStateMixin {
  late TabController tabController;

  DateTime timeNow = DateTime.now();
  RxBool isLoading = false.obs;
  RxBool isShowOverview = false.obs;
  RxBool isChecked = false.obs;
  String uuid = '';
  RxList<Shipmodel> shipList = RxList<Shipmodel>();

  RxList<bool> checkedValues = <bool>[].obs;
  final RxBool isExpanded = false.obs;
  Timer? _debounce;

  int totalCount = 0;
  int page = 1;
  int pageSize = 20;
  int totalPage = 0;

  // Filter
  RxBool isSearchLoading = false.obs;
  RxList<Shipmodel> searchList = RxList<Shipmodel>();

  RxList<String> selectList = RxList<String>();

  RxList<Shipmodel> searchRFIDList = RxList<Shipmodel>();
  TextEditingController textSearchship = TextEditingController();
  ScrollController scrollController = ScrollController();

  String uuidUser = '';
  RxBool isShipLoading = false.obs;
  RxString selectedStatus = ''.obs;

  @override
  void onInit() async {
    tabController = TabController(length: 4, vsync: this);

    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        if (totalPage > page) {
          page++;
          GetShipList();
        }
      }
    });
    await GetShipList();
    isLoading.value = false;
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
    String keyword = textSearchship.text.toLowerCase();
    String status = selectedStatus.value;

    searchList.value = shipList.where((ship) {
      bool matchesKeyword = ship.code!.toLowerCase().contains(keyword);
      bool matchesStatus = status.isEmpty ||
          (status == 1 && ship.status == 1) ||
          (status == 0 && ship.status == 0);
      return matchesKeyword && matchesStatus;
    }).toList();
  }

  refreshData() async {
    page = 1;
    shipList.clear();
    await GetShipList();
  }

  onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 700), () {
      refreshData();
    });
  }

  GetShipList() async {
    shipList.clear();
    try {
      String formattedTime = DateFormat('MM/dd/yyyy HH:mm:ss').format(timeNow);
      var param = {
        "keyCert":
            Utils.generateMd5(Constant.NEXT_PUBLIC_KEY_CERT + formattedTime),
        "time": formattedTime,
        "keyword": textSearchship.text,
        "page": page,
        "pageSize": pageSize,
        "status": selectedStatus.value.isNotEmpty
            ? int.tryParse(selectedStatus.value)
            : null,
        "isDescending": 0,
        "isPaging": 1,
        "typeFind": 2,
      };
      var data =
          await APICaller.getInstance().post('v1/Ship/get-list-ship', param);
      if (data != null) {
        List<dynamic> list = data['items'];
        var listItem =
            list.map((dynamic json) => Shipmodel.fromJson(json)).toList();
        shipList.addAll(listItem);
      }
    } catch (e) {
      Utils.showSnackBar(title: 'notification'.tr, message: '$e');
    }
  }
}
