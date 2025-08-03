import 'package:app_flutter/Global/Constant.dart';
import 'package:app_flutter/Global/GlobalValue.dart';
import 'package:app_flutter/Router/AppPage.dart';
import 'package:app_flutter/Services/APICaller.dart';
import 'package:app_flutter/Utils/Utils.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class Auth {
  static Future<bool> isTokenExpired() async {
    try {
      String? token = await Utils.getStringValueWithKey(Constant.ACCESS_TOKEN);
      if (token == null || token.isEmpty) {
        return true;
      }
      DateTime now = DateTime.now();
      String? expiryTimeString =
          await Utils.getStringValueWithKey(Constant.TOKEN_EXPIRY);
      if (expiryTimeString == null || expiryTimeString.isEmpty) {
        return true;
      }
      DateTime expiryTime =
          DateFormat('MM/dd/yyyy HH:mm:ss').parse(expiryTimeString);

      // Kiểm tra nếu thời gian hiện tại đã quá thời gian hết hạn
      return now.isAfter(expiryTime);
    } catch (e) {
      print('Lỗi khi kiểm tra token: $e');
      return true;
    }
  }

  static checkLogin() async {
    bool tokenExpired = await isTokenExpired();
    if (tokenExpired == true) {
      Get.offAllNamed(Routes.onbroading); // Chuyển hướng nếu token hết hạn
      return;
    } else {
      Get.offAllNamed(Routes.home);
    }
  }

  static backLogin(bool isRun) async {
    if (!isRun) {
      return null;
    }

    await Utils.saveStringWithKey(Constant.ACCESS_TOKEN, '');
    await Utils.saveStringWithKey(Constant.USERNAME, '');
    await Utils.saveStringWithKey(Constant.PASSWORD, '');
    if (Get.currentRoute != Routes.login) {
      Get.offAllNamed(Routes.login);
    }
  }

  static login({String? userName, String? password}) async {
    DateTime timeNow = DateTime.now();
    String formattedTime = DateFormat('MM/dd/yyyy HH:mm:ss').format(timeNow);

    String userNamePreferences =
        await Utils.getStringValueWithKey(Constant.USERNAME);
    String passwordPreferences =
        await Utils.getStringValueWithKey(Constant.PASSWORD);

    var param = {
      "keyCert":
          Utils.generateMd5(Constant.NEXT_PUBLIC_KEY_CERT + formattedTime),
      "time": formattedTime,
      "username": userName ?? userNamePreferences,
      "password": Utils.generateMd5(password ?? passwordPreferences),
      "ip": "",
      "address": ""
      // "fcmToken": await Utils.getStringValueWithKey(Constant.FCMTOKEN)
    };
    try {
      var data = await APICaller.getInstance().post('v1/Account/login', param);
      print(data);

      if (data != null) {
        GlobalValue.getInstance().setToken('Bearer ${data['data']['token']}');
        Utils.saveStringWithKey(Constant.ACCESS_TOKEN, data['data']['token']);

        // Đặt thời gian hết hạn là 1 ' kể từ bây giờ
        DateTime expiryTime = DateTime.now().add(Duration(minutes: 1));
        String formattedExpiryTime =
            DateFormat('MM/dd/yyyy HH:mm:ss').format(expiryTime);
        Utils.saveStringWithKey(Constant.TOKEN_EXPIRY, formattedExpiryTime);

        Utils.saveStringWithKey(
            Constant.UUID_USER, data['data']['userUuid'] ?? '');
        Utils.saveStringWithKey(
            Constant.UUID_USER_ACC, data['data']['uuid'] ?? '');
        Utils.saveStringWithKey(
            Constant.USERNAME, data['data']['userName'] ?? '');
        Utils.saveStringWithKey(
            Constant.FULL_NAME, data['data']['fullname'] ?? '');
        Utils.saveStringWithKey(
            Constant.AVATAR_USER, data['data']['avatar'] ?? '');
        Utils.saveStringWithKey(
            Constant.REGENCY_UUID, data['data']['regencyUuid'] ?? '');
        Utils.saveStringWithKey(
            Constant.PASSWORD, password ?? passwordPreferences);
        Get.offAllNamed(Routes.weighingslip);
      } else {
        backLogin(true);
      }
    } catch (e) {
      Utils.showSnackBar(title: 'Thông báo', message: '$e');
    }
  }
}
