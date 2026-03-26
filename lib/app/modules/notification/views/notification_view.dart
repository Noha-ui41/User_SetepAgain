import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_stepagin/app/modules/navbar/bottom_navbar.dart';
import '../controller/notification_controller.dart';

class NotificationView extends GetView<NotificationController> {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),
      bottomNavigationBar: CustomBottomNavBar(currentIndex: 4),

      body: SafeArea(
        child: Column(
          children: [

            ///  HEADER
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [

                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const Icon(Icons.arrow_back),
                  ),

                  const Expanded(
                    child: Center(
                      child: Text(
                        "Notifications",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const Icon(Icons.settings),
                ],
              ),
            ),

            /// 🔘 TABS
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _tab("All", 0),
                _tab("Unread", 1),
                _tab("System", 2),
              ],
            )),

            const SizedBox(height: 10),

            /// 📋 LIST
            Expanded(
              child: Obx(() => ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: controller.filteredList.length,
                itemBuilder: (context, index) {

                  final item = controller.filteredList[index];

                  return GestureDetector(
                    onTap: () {
                      controller.markAsRead(index);
                    },

                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),

                      decoration: BoxDecoration(
                        color: item.isRead
                            ? Colors.white
                            : const Color(0xffEEF2FF),

                        borderRadius: BorderRadius.circular(16),

                        border: Border.all(
                          color: item.isRead
                              ? Colors.transparent
                              : const Color(0xff2563EB).withOpacity(.3),
                        ),
                      ),

                      child: Row(
                        children: [

                          /// 🔵 ICON
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: const Color(0xff2563EB),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(item.icon,
                                color: Colors.white),
                          ),

                          const SizedBox(width: 12),

                          /// 📝 TEXT
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [

                                Text(
                                  item.title,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600),
                                ),

                                const SizedBox(height: 4),

                                Text(
                                  item.message,
                                  style: const TextStyle(
                                      color: Colors.grey),
                                ),
                              ],
                            ),
                          ),

                          /// ⏱ + DOT
                          Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.end,
                            children: [

                              Text(
                                item.time,
                                style: const TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey),
                              ),

                              const SizedBox(height: 6),

                              if (!item.isRead)
                                const CircleAvatar(
                                  radius: 4,
                                  backgroundColor:
                                      Color(0xff2563EB),
                                )
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              )),
            )
          ],
        ),
      ),
    );
  }

  /// 🔘 TAB UI
  Widget _tab(String title, int index) {
    return GestureDetector(
      onTap: () => controller.selectedTab.value = index,

      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              color: controller.selectedTab.value == index
                  ? const Color(0xff2563EB)
                  : Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            height: 2,
            width: 30,
            color: controller.selectedTab.value == index
                ? const Color(0xff2563EB)
                : Colors.transparent,
          )
        ],
      ),
    );
  }
}