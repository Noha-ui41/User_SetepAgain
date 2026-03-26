import 'package:get/get.dart';
import 'package:user_stepagin/app/modules/appointments/bindings/appointment_binding.dart';
import 'package:user_stepagin/app/modules/appointments/views/appointment_view.dart';
import 'package:user_stepagin/app/modules/chats/bindings/chat_binding.dart';
import 'package:user_stepagin/app/modules/chats/bindings/chat_list_binding.dart';
import 'package:user_stepagin/app/modules/chats/views/chat_list_view.dart';
import 'package:user_stepagin/app/modules/chats/views/chat_view.dart';
import 'package:user_stepagin/app/modules/home/views/home_view.dart';
import 'package:user_stepagin/app/modules/notification/bindings/notification_binding.dart';
import 'package:user_stepagin/app/modules/notification/views/notification_view.dart';
import 'package:user_stepagin/app/modules/notifications/bindings/notification_bindings.dart';
import 'package:user_stepagin/app/modules/notifications/views/notifcation_view.dart';

import 'package:user_stepagin/app/modules/request/bindings/request_binding.dart';
import 'package:user_stepagin/app/modules/request/views/requset_view.dart';
import 'package:user_stepagin/app/modules/tracking/binding/tracking_binding.dart';
import 'package:user_stepagin/app/modules/tracking/views/tracking_view.dart';

import '../modules/home/bindings/home_binding.dart';


import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: Routes.home,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.appointments,
      page: () => AppointmentView(),
      binding: AppointmentBinding(),
    ),
    GetPage(
      name: Routes.request,
      page: () => RequestView(),
      binding: RequestBinding(),
    ),
    GetPage(
      name: Routes.chatlist,
      page: () => ChatListView(),
      binding: ChatListBinding(),
    ),
    GetPage(
      name: Routes.chat,
      page: () => ChatView(),
      binding: ChatBinding(),
    ),
    GetPage(
      name: Routes.tracking,
      page: () => TrackingView(),
      binding: TrackingBinding(),
    ),
    GetPage(
      name: Routes.notification,
      page: () => NotificationView(),
      binding: NotificationBinding(),
    ),
  ];
}