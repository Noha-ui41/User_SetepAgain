import 'package:get/get.dart';

class NotificationsController extends GetxController {
  var selectedTab = 0.obs;

  var notifications = [
    {
      "title": "Appointment Confirmed",
      "desc": "Your fitting session has been scheduled for Oct 24",
      "time": "2 min ago",
      "type": "all"
    },
    {
      "title": "New Exercise Assigned",
      "desc": "Your therapist added a home training plan",
      "time": "1 hour ago",
      "type": "unread"
    },
    {
      "title": "Weekly Progress Report",
      "desc": "You reached your weekly goal",
      "time": "3 hours ago",
      "type": "system"
    },
  ].obs;
}