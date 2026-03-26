import 'package:get/get.dart';
import 'package:user_stepagin/app/modules/request/controllers/request_controller.dart';



class RequestBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RequestController());
  }
}