import 'package:app_flutter/Controller/Login/LoginController.dart';
import 'package:app_flutter/Services/Auth.dart';
import 'package:app_flutter/View/Account/ForgotPassword.dart';
import 'package:app_flutter/View/Dashboard.dart';
import 'package:app_flutter/View/Home/Home.dart';
import 'package:app_flutter/View/WeighingSlip/WeighingSlip.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Login extends StatelessWidget {
  const Login({super.key});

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
              () => Column(
                children: [
                  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.only(left: 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Chào Mừng Quay Trở Lại!',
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
                          'Đăng nhập tài khoản',
                          style: TextStyle(
                              fontSize: 18,
                              color: Colors.black,
                              fontWeight: FontWeight.w400),
                        ),
                        SizedBox(height: 39),
                        Text(
                          'Tài khoản',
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
                            controller: controller.textUserName,
                            onChanged: (value) {},
                            decoration: const InputDecoration(
                              hintText: 'Tài khoản',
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
                        SizedBox(height: 16),
                        Text(
                          'Mật khẩu',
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
                            obscureText: controller.isHidePassword.value,
                            controller: controller.textPass,
                            onChanged: (value) {},
                            decoration: InputDecoration(
                              hintText: 'Mật khẩu',
                              hintStyle: TextStyle(
                                  color: Color.fromRGBO(189, 189, 189, 1)),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 10),
                              border: InputBorder.none,
                              suffixIcon: InkWell(
                                onTap: () {
                                  controller.isHidePassword.value =
                                      !controller.isHidePassword.value;
                                },
                                child: Padding(
                                  padding: EdgeInsets.all(12),
                                  child: SvgPicture.asset(
                                      controller.isHidePassword.value
                                          ? 'assets/icons/hidden.svg'
                                          : 'assets/icons/eye_login.svg',
                                      fit: BoxFit.cover),
                                ),
                              ),
                            ),
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w500),
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: GestureDetector(
                            onTap: () {
                              Get.to(() => const ForgotPassword());
                            },
                            child: Text(
                              'Quên mật khẩu?',
                              style: TextStyle(
                                  fontSize: 14,
                                  color: const Color(0xFF0089FF),
                                  fontWeight: FontWeight.w400),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        ElevatedButton(
                          onPressed: () async {
                            await Auth.login(
                                userName: controller.textUserName.text,
                                password: controller.textPass.text);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color(0xFF0089FF), // Màu nền nút
                            padding: EdgeInsets.symmetric(
                                horizontal: 146, vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Đăng Nhập',
                            style: TextStyle(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
