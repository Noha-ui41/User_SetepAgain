import 'package:get/get.dart';
import 'package:user_stepagin/app/modules/chats/controller/chat_controller.dart';

class ChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChatController>(() => ChatController(),);
  }
}