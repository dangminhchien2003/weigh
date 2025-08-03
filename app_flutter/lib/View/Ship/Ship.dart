import 'package:app_flutter/Controller/Ship/ShipController.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class Ship extends StatelessWidget {
  const Ship({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Shipcontroller());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D74FF),
        title: Text(
          'Quản lý tàu',
          style: TextStyle(color: Colors.white, fontSize: 14),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_outlined, color: Colors.white),
          onPressed: () => Get.back(),
          color: Colors.white,
        ),
      ),
      body: Obx(
        () => (controller.isLoading.value)
            ? const Center(child: CircularProgressIndicator())
            : Container(
                color: const Color.fromARGB(153, 233, 233, 233),
                child: Stack(
                  children: [
                    Column(
                      children: [
                        Container(
                          color: const Color.fromARGB(255, 238, 238, 238),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 20.0, horizontal: 20.0),
                            child: TextField(
                              controller: controller.textSearchship,
                              onChanged: (value) =>
                                  controller.onSearchChanged(),
                              decoration: InputDecoration(
                                hintText: "Tìm kiếm theo mã và logo tàu...",
                                hintStyle: const TextStyle(fontSize: 14),
                                filled: true,
                                fillColor:
                                    const Color.fromARGB(255, 255, 255, 255),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 20.0),
                                prefixIcon: const Icon(Icons.search),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide.none,
                                ),
                                suffixIcon: Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: GestureDetector(
                                    onTap: () => bottomSheetFilter(
                                        context: context,
                                        controller: controller),
                                    child: SvgPicture.asset(
                                      'assets/icons/filter.svg',
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          child: Padding(
                            padding: const EdgeInsets.only(
                                left: 20, right: 20, top: 13, bottom: 11),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "DANH SÁCH TÀU: ",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400),
                                ),
                                Text(
                                  "${controller.shipList.length}",
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.blue,
                                      fontWeight: FontWeight.w400),
                                )
                              ],
                            ),
                          ),
                        ),
                        Obx(
                          () => (controller.shipList.isEmpty)
                              ? const Center(child: Text("Không có dữ liệu"))
                              : Expanded(
                                  child: ListView.builder(
                                    controller: controller.scrollController,
                                    padding: const EdgeInsets.only(
                                        bottom: 10, left: 20, right: 20),
                                    itemCount: controller.shipList.length,
                                    itemBuilder: (context, index) {
                                      return ShipCard(
                                          controller: controller, index: index);
                                    },
                                  ),
                                ),
                        ),
                      ],
                    ),
                    Positioned(
                      bottom: 20,
                      right: 10,
                      child: GestureDetector(
                        onTap: () {
                          Get.toNamed('/addship');
                        },
                        child: Container(
                          height: 50,
                          width: 50,
                          child: const CircleAvatar(
                            radius: 30,
                            backgroundColor: Colors.blue,
                            child: Icon(
                              Icons.add,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  //
  void bottomSheetFilter({
    required BuildContext context,
    required Shipcontroller controller,
  }) async {
    RxList<String> teamSelectListCache = RxList<String>();
    RxString selectedStatusCache = "".obs;

    teamSelectListCache.addAll(controller.selectList);
    selectedStatusCache.value = controller.selectedStatus.value;

    controller.isShipLoading.value = true;
    await controller.GetShipList();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.95,
          builder: (context, scrollController) {
            return Container(
              color: Colors.white,
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Obx(
                () => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Bộ lọc',
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 18),
                          ),
                          InkWell(
                            onTap: () => Navigator.pop(context),
                            child: const Icon(Icons.close),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Trạng thái',
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 14),
                          ),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            value: selectedStatusCache.value.isNotEmpty &&
                                    ['Đang hoạt động', 'Không hoạt động']
                                        .contains(selectedStatusCache.value)
                                ? selectedStatusCache.value
                                : null,
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 12),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            items: ['Đang hoạt động', 'Không hoạt động']
                                .map((status) => DropdownMenuItem(
                                      value: status,
                                      child: Text(status),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              selectedStatusCache.value = value ?? "";
                            },
                            hint: const Text('Chọn trạng thái...'),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              controller.selectList.clear();
                              controller.selectedStatus.value = "";
                              controller.refreshData();
                              Navigator.pop(context);
                            },
                            child: const Text("Xóa bộ lọc"),
                          ),
                          const SizedBox(width: 16),
                          ElevatedButton(
                            onPressed: () {
                              controller.selectList = teamSelectListCache;

                              controller.selectedStatus.value =
                                  selectedStatusCache.value == 'Đang hoạt động'
                                      ? '1'
                                      : selectedStatusCache.value ==
                                              'Không hoạt động'
                                          ? '0'
                                          : '';
                              controller.refreshData();
                              Navigator.pop(context);
                            },
                            child: Text(
                              "Áp dụng (${teamSelectListCache.length + (selectedStatusCache.value.isNotEmpty ? 1 : 0)})",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class ShipCard extends StatelessWidget {
  final Shipcontroller controller;
  final int index;

  const ShipCard({super.key, required this.index, required this.controller});

  @override
  Widget build(BuildContext context) {
    final ship = controller.shipList[index];
    if (ship == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/icons/empty-folder.svg',
              height: 100,
              width: 100,
            ),
            const SizedBox(height: 5),
            const Text("không có dữ liệu")
          ],
        ),
      );
    }

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRow(
                lable: "Trạng thái:",
                value: ship.status == 1 ? 'Hoạt động' : 'Không hoạt động',
                color: ship.status == 1 ? Colors.green : Colors.red),
            _buildRow(
                lable: "Mã tàu:",
                value: ship.licensePalate ?? '---',
                color: Colors.blue),
            _buildRow(
                lable: "Logo tàu:",
                value: ship.code ?? '---',
                color: Colors.black),
            _buildRow(
                lable: "Thời gian tạo:",
                value: ship.created ?? '---',
                color: Colors.black),
            _buildRow(
                lable: "Thời gian cập nhập:",
                value: ship.updatedTime ?? '---',
                color: Colors.black),
            _buildRow(
                lable: "Mô tả:",
                value: ship.description ?? '---',
                color: Colors.black),
            _buildActions(ship.status ?? 0),
          ],
        ),
      ),
    );
  }
}

Widget _buildRow({
  required String lable,
  required String value,
  required Color color,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          lable,
          style: const TextStyle(fontSize: 12),
        ),
        Text(value, style: TextStyle(fontSize: 12, color: color))
      ],
    ),
  );
}

Widget _buildActions(int status) {
  return Container(
    decoration: const BoxDecoration(
      border: Border(
        top: BorderSide(color: Color.fromARGB(255, 216, 215, 215)),
      ),
    ),
    padding: const EdgeInsets.only(top: 5.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        GestureDetector(
          onTap: () {},
          child: const Row(
            children: [
              Icon(
                Icons.edit,
                size: 16,
                color: Colors.blue,
              ),
              Text('Chỉnh sửa',
                  style: TextStyle(fontSize: 12, color: Colors.blue)),
            ],
          ),
        ),
        Container(
          height: 30,
          width: 1,
          color: const Color.fromARGB(255, 224, 224, 224),
        ),
        GestureDetector(
          onTap: () {},
          child: const Row(
            children: [
              Icon(Icons.lock, size: 16),
              Text('Khóa', style: TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ],
    ),
  );
}
