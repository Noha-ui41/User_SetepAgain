import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/notification_model.dart';

class NotificationController extends GetxController {

  var selectedTab = 0.obs; // 0=All 1=Unread 2=System

  var notifications = <AppNotification>[].obs;

  @override
  void onInit() {
    super.onInit();

    notifications.addAll([
      AppNotification(
        title: "technican",
        message: "Hello, I Have Arrived At Your...",
        time: "1M AGO",
        icon: Icons.build,
        isRead: false,
        type: "system",
      ),
      AppNotification(
        title: "Appointment Confirmed",
        message: "Your fitting session scheduled...",
        time: "2M AGO",
        icon: Icons.calendar_today,
        isRead: true,
        type: "system",
      ),
      AppNotification(
        title: "New Exercise Assigned",
        message: "Your therapist added training...",
        time: "1H AGO",
        icon: Icons.fitness_center,
        isRead: true,
        type: "system",
      ),
    ]);
  }

  /// 👇 فلترة
  List<AppNotification> get filteredList {
    if (selectedTab.value == 1) {
      return notifications.where((e) => !e.isRead).toList();
    } else if (selectedTab.value == 2) {
      return notifications.where((e) => e.type == "system").toList();
    }
    return notifications;
  }

  /// 👇 لما تضغطي
  void markAsRead(int index) {
    notifications[index].isRead = true;
    notifications.refresh();
  }
}