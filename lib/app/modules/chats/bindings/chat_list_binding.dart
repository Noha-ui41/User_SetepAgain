import 'package:get/get.dart';
import 'package:user_stepagin/app/modules/chats/controller/chat_list_controller.dart';

class ChatListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChatListController>(() => ChatListController(),);
  }
}