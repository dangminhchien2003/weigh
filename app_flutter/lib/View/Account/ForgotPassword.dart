import 'package:app_flutter/Controller/Login/LoginController.dart';
import 'package:app_flutter/View/Account/SentOTP.dart';
import 'package:app_flutter/View/Login/Login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Logincontroller());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Builder(builder: (BuildContext context) {
          return IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Icon(Icons.arrow_back_ios_outlined));
        }),
      ),
      body: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Obx(
              () {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Visibility(
                        visible: controller.isOTP.value, child: Container()),
                    SizedBox(
                      height: 20,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Quên mật khẩu',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF0089FF),
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Text(
                            'Chúng tôi sẽ gửi cho bạn một liên kết đổi mật khẩu đến địa chỉ email bạn đã cung cấp trước đó.',
                            style: TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                                fontWeight: FontWeight.w400),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          Text(
                            'Email',
                            style: TextStyle(
                                fontSize: 14,
                                color: const Color.fromARGB(255, 20, 20, 20),
                                fontWeight: FontWeight.w400),
                          ),
                          SizedBox(height: 10),
                          Container(
                            height: 50,
                            decoration: BoxDecoration(
                              color: Color.fromRGBO(255, 255, 255, 1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  width: 1,
                                  color: Color.fromRGBO(228, 230, 236, 1)),
                            ),
                            child: TextField(
                              controller: controller.textEmail,
                              onChanged: (value) {
                                controller.isButtonDisabled.value =
                                    value.isEmpty;
                              },
                              decoration: const InputDecoration(
                                hintText: 'Nhập địa chỉ Email',
                                prefixIcon: Icon(Icons.email_outlined),
                                hintStyle: TextStyle(
                                    color: Color.fromRGBO(189, 189, 189, 1)),
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 10),
                                border: InputBorder.none,
                              ),
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w500),
                            ),
                          ),
                          SizedBox(height: 20),
                          ElevatedButton(
                            onPressed: controller.isButtonDisabled.value
                                ? null
                                : () {
                                    Get.to(() => SentOTP());
                                    controller.sendEmail();
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: controller.isButtonDisabled.value
                                  ? const Color.fromARGB(255, 110, 173,
                                      231) // Màu xám khi không có email
                                  : const Color.fromARGB(255, 0, 106,
                                      172), // Màu xanh đậm khi có email
                              padding: EdgeInsets.symmetric(
                                  horizontal: 125, vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text(
                              'Lấy lại mật khẩu',
                              style: TextStyle(
                                  color:
                                      const Color.fromARGB(255, 255, 255, 255),
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
