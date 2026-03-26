import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/chat_controller.dart';

class ChatView extends GetView<ChatController> {
  ChatView({super.key});

  final textController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      body: Column(
        children: [

          /// 🔝 HEADER
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
            ),
            child: Row(
              children: [

                GestureDetector(
                  onTap: () => Get.back(),
                  child: const Icon(Icons.arrow_back),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    children: const [
                      Text(
                        "Support Technician",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: 2),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 4,
                            backgroundColor: Colors.green,
                          ),
                          SizedBox(width: 6),
                          Text(
                            "Online",
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      )
                    ],
                  ),
                ),

                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xffE7F0FF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.call, color: Color(0xff2563EB)),
                )
              ],
            ),
          ),

          /// MESSAGES
          Expanded(
            child: Obx(() => ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: controller.messages.length,
              itemBuilder: (context, index) {

                final msg = controller.messages[index];

                return Align(
                  alignment: msg.isMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Column(
                    crossAxisAlignment: msg.isMe
                        ? CrossAxisAlignment.end
                        : CrossAxisAlignment.start,
                    children: [

                      Text(
                        msg.isMe ? "You • ${msg.time}" : "Technician • ${msg.time}",
                        style: const TextStyle(fontSize: 11, color: Colors.grey),
                      ),

                      const SizedBox(height: 4),

                      Row(
                        mainAxisAlignment: msg.isMe
                            ? MainAxisAlignment.end
                            : MainAxisAlignment.start,
                        children: [

                          if (!msg.isMe)
                            const CircleAvatar(
                              radius: 14,
                              backgroundImage:AssetImage("assets/images/doc.jpeg")
                            ),

                          const SizedBox(width: 6),

                          Container(
                            padding: const EdgeInsets.all(12),
                            constraints: const BoxConstraints(maxWidth: 250),
                            decoration: BoxDecoration(
                              color: msg.isMe
                                  ? const Color(0xff2563EB)
                                  : const Color(0xffE5E7EB),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              msg.text,
                              style: TextStyle(
                                color: msg.isMe
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                          ),

                          const SizedBox(width: 6),

                          if (msg.isMe)
                            const CircleAvatar(
                              radius: 14,
                              backgroundImage: AssetImage("assets/images/user_chat.jpeg"),
                            ),
                        ],
                      ),

                      const SizedBox(height: 12),
                    ],
                  ),
                );
              },
            )),
          ),

          /// ✍️ INPUT
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Row(
              children: [

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xffF1F5F9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [

                        const Icon(Icons.attach_file, color: Colors.grey),

                        Expanded(
                          child: TextField(
                            controller: textController,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: "Type your message...",
                            ),
                          ),
                        ),

                        const Icon(Icons.emoji_emotions_outlined,
                            color: Colors.grey),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                GestureDetector(
                  onTap: () {
                    controller.sendMessage(textController.text);
                    textController.clear();
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xff2563EB),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.send, color: Colors.white),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}