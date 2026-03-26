import 'package:get/get.dart';
import 'package:user_stepagin/app/modules/notifications/controllers/notification_controller.dart';


class NotificationsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NotificationsController>(
      () => NotificationsController(),
    );
  }
}