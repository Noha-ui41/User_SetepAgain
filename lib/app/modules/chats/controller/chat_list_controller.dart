

import 'package:get/get.dart';
import 'package:user_stepagin/app/modules/chats/model/chat_item_model.dart';

class ChatListController extends GetxController {

  var chats = <ChatItem>[].obs;

  @override  
  void onInit() {
    super.onInit();

    chats.addAll([
      ChatItem(
        name: "Dr. Mohamed Hassan",
        message: "lets proceed with hte adjustment...", 
        time: "2h ago", 
        unread: 1, 
        image: "https://i.pravatar.cc/150?img=1",),
      ChatItem(
        name: "factory support",
        message: "order #45321 is ready for assembly", 
        time: "4h ago", 
        unread: 2, 
        image: "https://i.pravatar.cc/150?img=8",),
      
    ]);
  }

}