import 'package:app_flutter/Controller/Truck/TruckController.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_check_box_rounded/flutter_check_box_rounded.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Addtruck extends StatelessWidget {
  const Addtruck({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Truckcontroller());

    String? selectedValue;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D74FF),
        title: Text(
          'Thêm xe hàng',
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
        ),
        leading: Builder(builder: (BuildContext context) {
          return IconButton(
            icon: const Icon(Icons.arrow_back_ios_outlined),
            onPressed: () {
              Get.back();
            },
            style: ButtonStyle(
              foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
            ),
            tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
          );
        }),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Text(
                "Hủy",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: const TextSpan(
                              style:
                                  TextStyle(fontSize: 16, color: Colors.black),
                              children: [
                                TextSpan(
                                  text: "Loại xe hàng ",
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: Color.fromARGB(255, 18, 18, 18)),
                                ),
                                TextSpan(
                                  text: '*',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.red),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 6,
                          ),
                          TextField(
                            onChanged: (value) {},
                            decoration: InputDecoration(
                              hintText: 'Nhập loại xe',
                              hintStyle: const TextStyle(
                                  color: Color.fromARGB(255, 209, 208, 208)),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Color.fromARGB(255, 255, 255, 255),
                                    width: 0.5),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: const TextSpan(
                              style:
                                  TextStyle(fontSize: 16, color: Colors.black),
                              children: [
                                TextSpan(
                                  text: "Biển số ",
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: Color.fromARGB(255, 18, 18, 18)),
                                ),
                                TextSpan(
                                  text: '*',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.red),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 6,
                          ),
                          TextField(
                            onChanged: (value) {},
                            decoration: InputDecoration(
                              hintText: 'VD:34A99999',
                              hintStyle: const TextStyle(
                                  color: Color.fromARGB(255, 209, 208, 208)),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Color.fromARGB(255, 211, 210, 210),
                                    width: 0),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: const TextSpan(
                              style:
                                  TextStyle(fontSize: 16, color: Colors.black),
                              children: [
                                TextSpan(
                                  text: "Logo xe ",
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: Color.fromARGB(255, 18, 18, 18)),
                                ),
                                TextSpan(
                                  text: '*',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.red),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 6,
                          ),
                          TextField(
                            onChanged: (value) {},
                            decoration: InputDecoration(
                              hintText: 'Nhập logo xe',
                              hintStyle: const TextStyle(
                                  color: Color.fromARGB(255, 209, 208, 208)),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Color.fromARGB(255, 211, 210, 210),
                                    width: 0),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: const TextSpan(
                              style:
                                  TextStyle(fontSize: 16, color: Colors.black),
                              children: [
                                TextSpan(
                                  text: "Phân loại xe ",
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: Color.fromARGB(255, 18, 18, 18)),
                                ),
                                TextSpan(
                                  text: '*',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.red),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 6,
                          ),
                          Row(
                            children: [
                              Obx(
                                () => CheckBoxRounded(
                                  isChecked: controller.isChecked.value,
                                  onTap: (bool? value) {},
                                  borderColor: Colors.grey,
                                  size: 20,
                                  checkedColor:
                                      const Color.fromARGB(255, 0, 34, 255),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text('Xe KV cảng xuất khẩu'),
                              const SizedBox(width: 150),
                              Obx(
                                () => CheckBoxRounded(
                                  isChecked: controller.isChecked.value,
                                  onTap: (bool? value) {},
                                  borderColor: Colors.grey,
                                  size: 20,
                                  checkedColor:
                                      const Color.fromARGB(255, 0, 34, 255),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text('Xe khách hàng'),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: const TextSpan(
                              style:
                                  TextStyle(fontSize: 16, color: Colors.black),
                              children: [
                                TextSpan(
                                  text: "Khối lượng nhỏ nhất ",
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: Color.fromARGB(255, 18, 18, 18)),
                                ),
                                TextSpan(
                                  text: '*',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),

                          // TextField có đơn vị tính
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  keyboardType: TextInputType.number,
                                  onChanged: (value) {},
                                  decoration: InputDecoration(
                                    hintText: '0',
                                    hintStyle: const TextStyle(
                                        color: Color.fromARGB(255, 18, 18, 18)),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: const BorderSide(
                                          color: Color.fromARGB(
                                              255, 211, 210, 210),
                                          width: 0),
                                    ),

                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                    suffixText:
                                        'TẤN', // Chữ "TẤN" bên phải TextField
                                    suffixStyle: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              // Đơn vị tính "TẤN"
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: const TextSpan(
                              style:
                                  TextStyle(fontSize: 16, color: Colors.black),
                              children: [
                                TextSpan(
                                  text: "Khối lượng lớn nhất ",
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: Color.fromARGB(255, 18, 18, 18)),
                                ),
                                TextSpan(
                                  text: '*',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),

                          // TextField có đơn vị tính
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  keyboardType: TextInputType.number,
                                  onChanged: (value) {},
                                  decoration: InputDecoration(
                                    hintText: '0',
                                    hintStyle: const TextStyle(
                                        color: Color.fromARGB(255, 18, 18, 18)),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: const BorderSide(
                                          color: Color.fromARGB(
                                              255, 211, 210, 210),
                                          width: 0),
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                    suffixText: 'TẤN',
                                    suffixStyle: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              // Đơn vị tính "TẤN"
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: const TextSpan(
                              style:
                                  TextStyle(fontSize: 16, color: Colors.black),
                              children: [
                                TextSpan(
                                  text: "Người quản lý ",
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: Color.fromARGB(255, 18, 18, 18)),
                                ),
                                TextSpan(
                                  text: '*',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.red),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 6,
                          ),
                          // DropdownButton2
                          DropdownButtonFormField2(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            isExpanded: true,
                            hint: const Text(
                              'Lựa chọn',
                              style: TextStyle(fontSize: 14),
                            ),
                            items: controller.userList.map((user) {
                              return DropdownMenuItem(
                                value: user.code,
                                child: Text(
                                  user.fullName ?? '---',
                                  style: const TextStyle(fontSize: 13),
                                ),
                              );
                            }).toList(),
                            value: selectedValue,
                            onChanged: (value) {
                              selectedValue = value;
                            },
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Ghi chú ",
                            style: TextStyle(
                                fontSize: 16,
                                color: const Color.fromARGB(255, 18, 18, 18)),
                          ),
                          const SizedBox(
                            height: 6,
                          ),
                          TextField(
                            onChanged: (value) {},
                            maxLines: 5,
                            decoration: InputDecoration(
                              labelText: 'Ghi chú',
                              hintText: 'Nhập ghi chú',
                              hintStyle: TextStyle(color: Colors.grey),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 5,
                  width: Get.width,
                  color: const Color.fromARGB(255, 222, 221, 221),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "RFID *",
                            style: TextStyle(
                                fontSize: 16,
                                color: const Color.fromARGB(255, 18, 18, 18)),
                          ),
                          const SizedBox(
                            height: 6,
                          ),
                          TextField(
                            controller: controller.textSearch,
                            onChanged: (value) =>
                                controller.onSearchChangedRFID(),
                            decoration: InputDecoration(
                                hintText: "Tìm kiếm tên hoặc mã",
                                hintStyle: const TextStyle(
                                    fontSize: 14,
                                    color: Color.fromARGB(255, 210, 209, 209)),
                                filled: true,
                                fillColor: Colors.grey[200],
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                prefixIcon: const Icon(Icons.search,
                                    color: Colors.grey),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                )),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      Obx(() {
                        if (controller.rfidList.isEmpty) {
                          return const Center(
                              child: CircularProgressIndicator());
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 6.0),
                              child: Text(
                                "Đã chọn: ${controller.checkedValues.where((e) => e).length}",
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const Divider(height: 1, color: Colors.grey),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: controller.rfidList.length,
                              itemBuilder: (context, index) {
                                final rfid = controller.rfidList[index];
                                return Column(
                                  children: [
                                    CheckboxListTile(
                                      value: controller.checkedValues[index],
                                      onChanged: (bool? value) {
                                        controller.checkedValues[index] =
                                            value!;
                                      },
                                      title: Text(
                                        rfid.code ?? '---',
                                        style: const TextStyle(fontSize: 14),
                                      ),
                                      controlAffinity:
                                          ListTileControlAffinity.trailing,
                                      activeColor: Colors.blue,
                                    ),
                                    const Divider(
                                        height: 1, color: Colors.grey),
                                  ],
                                );
                              },
                            ),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
                Container(
                  alignment: Alignment.bottomCenter,
                  child: Positioned(
                    width: MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                      onPressed: () {
                        // Hành động của nút
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 6, 142, 253),
                        padding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 200),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "Lưu lại",
                        style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
