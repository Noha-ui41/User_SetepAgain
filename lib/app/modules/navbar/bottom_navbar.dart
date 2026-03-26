
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class CustomBottomNavBar extends StatelessWidget {

  final int currentIndex;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      height: 75,
      padding: const EdgeInsets.symmetric(horizontal: 10),

      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          _item(Icons.home_outlined, "Home", 0),
          _item(Icons.request_page_sharp, "Request", 1),
           _item(Icons.chat_bubble_outline, "Chat", 2),
          _item(Icons.location_on_outlined, "Tracking", 3),
          _item(Icons.notifications_none, "Alerts", 4),
          _item(Icons.person_outline, "Profile", 5),

        ],
      ),
    );
  }

  Widget _item(IconData icon, String label, int index) {

    final isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () {

        if(index == currentIndex) return;

        switch(index){

          case 0:
            Get.offNamed("/home");
            break;

          case 1:
            Get.offNamed("/request");
            break;

          case 2:
            Get.offNamed("/chatlist");
            break;

          case 3:
            Get.offNamed("/tracking");
            break;

          case 4:
            Get.offNamed("/notifications");
            break;

          case 5:
            Get.offNamed("/profile");
            break;
        }
      },

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          //  الخلفية اللي ورا الايقونة
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isSelected
                  ? Color(0xff2F6BFF).withValues(alpha: 0.15)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              size: 22,
              color: isSelected ? Color(0xff2F6BFF) : Colors.grey,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: isSelected ? Color(0xff2F6BFF) : Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}