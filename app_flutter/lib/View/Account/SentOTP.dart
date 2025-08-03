import 'package:app_flutter/Controller/Login/LoginController.dart';
import 'package:app_flutter/View/Account/ChangePassword.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class SentOTP extends StatelessWidget {
  const SentOTP({super.key});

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
                      height: 5,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: SvgPicture.asset(
                              'assets/icons/mail.svg',
                              width: 70,
                              height: 70,
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400),
                              children: [
                                TextSpan(
                                    text:
                                        'Chúng tôi đã gửi mã xác thực đã được gửi cho bạn qua địa chỉ email:'),
                                TextSpan(
                                  text: controller.textEmail.text,
                                  style: TextStyle(
                                    color: const Color(0xFF0089FF),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          Text(
                            'Mã OTP',
                            style: TextStyle(
                                fontSize: 14,
                                color: const Color.fromARGB(255, 20, 20, 20),
                                fontWeight: FontWeight.w400),
                            textAlign: TextAlign.left,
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
                              onChanged: (value) {},
                              decoration: const InputDecoration(
                                hintText: 'Nhập mã OTP',
                                prefixIcon: Icon(Icons.shield_outlined),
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
                            onPressed: () {
                              Get.to(() => const ChangePassword());
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0089FF),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 157, vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text(
                              'Tiếp tục',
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
