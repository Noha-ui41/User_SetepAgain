import 'package:get/get.dart';
import 'package:user_stepagin/app/modules/appointments/controllers/appointmet_controller.dart';


class AppointmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AppointmentController>(() => AppointmentController());
  }
}