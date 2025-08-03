import 'dart:convert';
import 'dart:io';

import 'package:app_flutter/Global/ColorHex.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Utils {
  static final Future<SharedPreferences> _prefs =
      SharedPreferences.getInstance();

  static Future saveStringWithKey(String key, String value) async {
    final SharedPreferences prefs = await _prefs;
    prefs.setString(key, value);
  }

  static Future getStringValueWithKey(String key) async {
    final SharedPreferences prefs = await _prefs;
    return prefs.getString(key) ?? '';
  }

  static void showSnackBar(
      {required String title,
      required String message,
      Color? colorText = Colors.white,
      Widget? icon,
      bool isDismissible = true,
      Duration duration = const Duration(seconds: 2),
      Duration animationDuration = const Duration(seconds: 1),
      Color? backgroundColor = Colors.black,
      SnackPosition? direction = SnackPosition.TOP,
      Curve? animation}) {
    Get.snackbar(
      title,
      message,
      colorText: colorText,
      duration: duration,
      animationDuration: animationDuration,
      icon: icon,
      backgroundColor: backgroundColor!.withOpacity(0.3),
      snackPosition: direction,
      forwardAnimationCurve: animation,
    );
  }

  static String generateMd5(String input) {
    return md5.convert(utf8.encode(input)).toString();
  }

  static String getStatusString(int value) {
    switch (value) {
      case 2:
        return 'Đang cân';
      case 3:
        return 'Tạm dừng';
      case 4:
        return 'Đã cân (chưa KCS)';
      case 5:
        return 'Đã KCS';
      case 6:
        return 'Chốt kế toán';
      default:
        return '---';
    }
  }

  static String getApprovalStatus(int status) {
    switch (status) {
      case 0:
        return 'Chưa duyệt';
      case 1:
        return 'QLK duyệt lại';
      case 2:
        return 'QLK đã duyệt';
      case 3:
        return 'KTK duyệt lại';
      case 4:
        return 'KTK đã duyệt';
      case 5:
        return 'Kết thúc';
      default:
        return '---';
    }
  }

  static String getWeightingType(int value) {
    switch (value) {
      case 1:
        return 'Cân nhập';
      case 2:
        return 'Cân xuất';
      case 3:
        return 'Cân dịch vụ';
      case 4:
        return 'Cân chuyển kho';
      case 5:
        return 'Cân xuất thẳng ';
      default:
        return '---';
    }
  }

  static String getImageDescription(int caseNumber) {
    switch (caseNumber) {
      case 1:
        return 'Phiếu nhập';
      case 2:
        return 'Phiếu xuất';
      case 3:
        return 'Phiếu dịch vụ';
      case 4:
        return 'Phiếu chuyển kho';
      case 5:
        return 'Phiếu xuất thẳng';
      default:
        return '-'; // Giá trị mặc định khi không khớp
    }
  }

  static String getActionVoteUpdate(int actionId) {
    switch (actionId) {
      case 5: // Duyệt phiếu
        return 'Duyệt phiếu';
      case 3: // Đổi trạng tháis
        return 'Đổi trạng thái';
      case 2: // Chỉnh sửa
        return 'Chỉnh sửa';
      case 6: // Từ chối duyệt
        return 'Từ chối duyệt';
      default:
        return '---'; // Trả về chuỗi rỗng nếu không phù hợp
    }
  }

  static String getScaleType(int value) {
    return value == 0 ? 'Cân lẻ' : 'Cân lô'; // 1 cân  lô
  }

  static String getClassification(int value) {
    return value == 0 ? 'Không cần sàng' : 'Cần sàng'; // 1 cần sàng
  }

  static Color gettextColorstate(int value) {
    switch (value) {
      case 0:
        return ColorHex.status_0;
      case 1:
        return ColorHex.status_1;
      case 2:
        return ColorHex.status_2;
      case 3:
        return ColorHex.status_3;
      case 4:
        return ColorHex.status_4;
      case 5:
        return ColorHex.status_5;
      default:
        return Colors.transparent;
    }
  }

  static Color getBorderColor(int value) {
    switch (value) {
      case 2:
        return ColorHex.border_2;
      case 3:
        return ColorHex.border_3;
      case 4:
        return ColorHex.border_4;
      case 5:
        return ColorHex.border_5;
      case 6:
        return ColorHex.border_6;
      default:
        return Colors.transparent;
    }
  }

  static Color getBackgroundColor(int value) {
    switch (value) {
      case 2:
        return ColorHex.background_2;
      case 3:
        return ColorHex.background_3;
      case 4:
        return ColorHex.background_4;
      case 5:
        return ColorHex.background_5;
      case 6:
        return ColorHex.background_6;
      default:
        return Colors.transparent;
    }
  }

  static Color gettextColor(int value) {
    switch (value) {
      case 2:
        return ColorHex.border_2;
      case 3:
        return ColorHex.border_3;
      case 4:
        return ColorHex.border_4;
      case 5:
        return ColorHex.border_5;
      case 6:
        return ColorHex.border_6;
      default:
        return Colors.transparent;
    }
  }
}
