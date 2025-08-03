import 'package:app_flutter/Global/Constant.dart';
import 'package:app_flutter/Utils/Utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  RxInt currentPageIndex = 0.obs;
  RxString fullName = ''.obs;
  RxString avatar = ''.obs;
  String email = '';
  RxBool isLoading = true.obs;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void onInit() async {
    fullName.value = await Utils.getStringValueWithKey(Constant.FULL_NAME);
    avatar.value = await Utils.getStringValueWithKey(Constant.AVATAR_USER);
    email = await Utils.getStringValueWithKey(Constant.USERNAME);
    isLoading.value = false;
    super.onInit();
  }

  void changePage(int index) {
    currentPageIndex.value = index;
  }
}
