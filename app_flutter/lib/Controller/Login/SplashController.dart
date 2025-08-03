import 'package:app_flutter/Global/Constant.dart';
import 'package:app_flutter/Router/AppPage.dart';
import 'package:app_flutter/Services/Auth.dart';
import 'package:app_flutter/Utils/Utils.dart';
import 'package:app_flutter/View/Home/Home.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  @override
  void onInit() async {
    super.onInit();
    String accessToken =
        await Utils.getStringValueWithKey(Constant.ACCESS_TOKEN);
    if (accessToken.isEmpty) {
      Get.offAllNamed(Routes.onbroading);
    } else {
      await Auth.checkLogin();
    }
  }
}
