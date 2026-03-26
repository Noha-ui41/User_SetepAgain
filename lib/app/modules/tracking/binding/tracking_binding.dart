import 'package:get/get.dart';
import 'package:user_stepagin/app/modules/tracking/controller/tracking_controller.dart';

class TrackingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TrackingController>(
      () => TrackingController(),
    );
  }
}