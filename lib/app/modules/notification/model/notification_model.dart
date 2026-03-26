import 'package:flutter/widgets.dart';

class AppNotification {
  final String title;
  final String message;
  final String time;
  final IconData icon;
   bool isRead ;
   String type ;

  AppNotification({
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
     required this.isRead,
     required this.type,
  });
}