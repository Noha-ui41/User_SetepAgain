import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_stepagin/app/modules/notifications/controllers/notification_controller.dart';


class NotificationsView extends GetView<NotificationsController> {

   const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffEDEFF3),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              /// 🔹 Top Bar
              Row(
                children: [
                  Icon(Icons.arrow_back),
                  Expanded(
                    child: Center(
                      child: Text(
                        "Notifications",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                  ),
                  Icon(Icons.settings)
                ],
              ),

              SizedBox(height: 20),

              /// 🔹 Tabs
              Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _tab("All", 0),
                      _tab("Unread", 1),
                      _tab("System", 2),
                    ],
                  )),

              SizedBox(height: 20),

              /// 🔹 List
              Expanded(
                child: Obx(() => ListView.builder(
                      itemCount: controller.notifications.length,
                      itemBuilder: (context, index) {
                        var item = controller.notifications[index];

                        bool highlight = index == 2;

                        return Container(
                          margin: EdgeInsets.only(bottom: 12),
                          padding: EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: highlight
                                ? Color(0xffE7F0FF)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            children: [

                              /// Icon
                              Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.blue.withValues(alpha: 0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(Icons.notifications,
                                    color: Colors.blue),
                              ),

                              SizedBox(width: 10),

                              /// Text
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(item["title"]!,
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold)),
                                    SizedBox(height: 5),
                                    Text(item["desc"]!,
                                        style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 12)),
                                  ],
                                ),
                              ),

                              /// Time
                              Text(item["time"]!,
                                  style: TextStyle(
                                      color: Colors.grey, fontSize: 10))
                            ],
                          ),
                        );
                      },
                    )),
              )
            ],
          ),
        ),
      ),
    );
  }

  /// 🔻 Tab Widget
  Widget _tab(String text, int index) {
    return Obx(() => GestureDetector(
          onTap: () {
            controller.selectedTab.value = index;
          },
          child: Column(
            children: [
              Text(
                text,
                style: TextStyle(
                  color: controller.selectedTab.value == index
                      ? Colors.blue
                      : Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 5),
              if (controller.selectedTab.value == index)
                Container(
                  height: 2,
                  width: 20,
                  color: Colors.blue,
                )
            ],
          ),
        ));
  }
}