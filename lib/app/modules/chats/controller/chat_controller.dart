import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class Message {
  final String text;
  final bool isMe;
  final String time;

  Message({
    required this.text,
    required this.isMe,
    required this.time,
  });
}

class ChatController extends GetxController {

  var messages = <Message>[].obs;
  var isTyping = false.obs;

  void sendMessage(String text) {
    if(text.trim().isEmpty) return;

    messages.add(Message(text: text, isMe: true, time: _getTime()));

    isTyping.value = true;

    Future.delayed(const Duration(seconds: 2), () {
      messages.add(Message(text: "Got it ", isMe: false, time: _getTime()));
      isTyping.value = false;
    });
  }
  String _getTime() {
    final now = DateTime.now();
    return "${now.hour}:${now.minute.toString().padLeft(2, '0')}";
  }

}
