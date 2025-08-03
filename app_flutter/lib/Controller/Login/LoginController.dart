import 'dart:async';
import 'package:app_flutter/Global/Constant.dart';
import 'package:app_flutter/Global/GlobalValue.dart';
import 'package:app_flutter/Router/AppPage.dart';
import 'package:app_flutter/Services/APICaller.dart';
import 'package:app_flutter/Services/Auth.dart';
import 'package:app_flutter/Utils/Utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class Logincontroller extends GetxController {
  TextEditingController textUserName = TextEditingController();
  TextEditingController textPass = TextEditingController();
  RxBool isHidePassword = true.obs;
  RxBool isLoading = false.obs;
  DateTime timeNow = DateTime.now();

  // Forgot password
  RxBool isOTP = false.obs;
  RxBool isButtonDisabled = true.obs;
  RxInt timerValue = 60.obs;
  Timer? timer;
  RxBool isHidePasswordNew = true.obs;
  RxBool isHidePasswordConfirm = true.obs;
  RxBool isForgotPasswordLoading = false.obs;
  TextEditingController textEmail = TextEditingController();
  TextEditingController textOTP = TextEditingController();
  TextEditingController textPasswordNew = TextEditingController();
  TextEditingController textPasswordConfirm = TextEditingController();

  startTimer() {
    isButtonDisabled.value = true;
    timerValue.value = 60;

    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (timerValue.value > 0) {
        timerValue.value--;
      } else {
        timer.cancel();
        isButtonDisabled.value = false;
      }
    });
  }

  sendEmail() async {
    if (textEmail.text.trim().isEmpty) {
      Utils.showSnackBar(
          title: 'notification'.tr, message: 'enter_email_address'.tr);
    } else if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$')
        .hasMatch(textEmail.text.trim())) {
      Utils.showSnackBar(
          title: 'notification'.tr, message: 'email_formatted'.tr);
    } else {
      String formattedTime = DateFormat('MM/dd/yyyy HH:mm:ss').format(timeNow);
      var param = {
        "keyCert":
            Utils.generateMd5(Constant.NEXT_PUBLIC_KEY_CERT + formattedTime),
        "time": formattedTime,
        "email": textEmail.text.trim()
      };
      try {
        var response =
            await APICaller.getInstance().post('v1/Account/send_otp', param);
        if (response != null) {
          startTimer();
        }
      } catch (e) {
        Utils.showSnackBar(title: 'notification'.tr, message: '$e');
      }
    }
  }

  enterOTP() async {
    if (textEmail.text.trim().isEmpty) {
      Utils.showSnackBar(
          title: 'notification'.tr, message: 'enter_email_address'.tr);
    } else if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$')
        .hasMatch(textEmail.text.trim())) {
      Utils.showSnackBar(
          title: 'notification'.tr, message: 'email_formatted'.tr);
    } else if (textOTP.text.trim().isEmpty) {
      Utils.showSnackBar(title: 'notification'.tr, message: 'enter_otp'.tr);
    } else {
      String formattedTime = DateFormat('MM/dd/yyyy HH:mm:ss').format(timeNow);
      var param = {
        "keyCert":
            Utils.generateMd5(Constant.NEXT_PUBLIC_KEY_CERT + formattedTime),
        "time": formattedTime,
        "otp": textOTP.text.trim(),
        "email": textEmail.text.trim()
      };
      try {
        var response =
            await APICaller.getInstance().post('v1/Account/enter_otp', param);
        if (response != null) {
          isOTP.value = !isOTP.value;
        }
      } catch (e) {
        Utils.showSnackBar(title: 'notification'.tr, message: '$e');
      }
    }
  }
}
