import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_stepagin/app/modules/navbar/bottom_navbar.dart';
import 'package:user_stepagin/app/modules/request/controllers/request_controller.dart';


class RequestView extends GetView<RequestController> {
  const RequestView({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      bottomNavigationBar: CustomBottomNavBar(currentIndex: 1),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// HEADER
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const Icon(Icons.arrow_back),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        "New Request",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                ],
              ),

              const SizedBox(height: 25),

              /// DESCRIPTION
              const Text(
                "Describe your complaint",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 12),

              Container(
                height: 120,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xffF9FAFB),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xffE5E7EB)),
                ),
                child: TextField(
                  cursorColor: Color(0xff2563EB),
                  controller: controller.descriptionController,
                  maxLines: null,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText:
                        "Please describe any issues, discomfort...",
                  ),
                ),
              ),

              const SizedBox(height: 25),

              ///  DOCTOR
              const Text(
                "Select Prosthetist",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xffF9FAFB),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xffE5E7EB)),
                ),
                child: Row(
                  children: const [

                    CircleAvatar(
                      radius: 24,
                      backgroundImage:
                          AssetImage("assets/images/doc.jpeg"),
                    ),

                    SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Dr. Sarah Miller",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Specialist Orthotist • 8 yrs exp.",
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xff9CA3AF),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Icon(Icons.keyboard_arrow_down),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              ///  DATE
              const Text(
                "Preferred Date",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xffF9FAFB),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xffE5E7EB)),
                ),

                child: Obx(() {

                  final days = controller.getDaysInMonth();

                  return Column(
                    children: [

                      /// Month
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [

                          Text(
                            controller.getMonthYear(),
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          Row(
                            children: [

                              GestureDetector(
                                onTap: controller.previousMonth,
                                child: _arrow(Icons.chevron_left),
                              ),

                              const SizedBox(width: 6),

                              GestureDetector(
                                onTap: controller.nextMonth,
                                child: _arrow(Icons.chevron_right),
                              ),
                            ],
                          )
                        ],
                      ),

                      const SizedBox(height: 15),

                      /// Days
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: const [
                          "MO","TU","WE","TH","FR","SA","SU"
                        ].map((e) => Text(
                          e,
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xff9CA3AF),
                          ),
                        )).toList(),
                      ),

                      const SizedBox(height: 12),

                      /// الأيام الفعلية
                      Wrap(
                        spacing: 8,
                        runSpacing: 10,
                        children: days.map((date) {

                          final isSelected =
                              controller.selectedDate.value.day == date.day &&
                              controller.selectedDate.value.month == date.month;

                          return GestureDetector(
                            onTap: () => controller.selectDate(date),

                            child: Container(
                              width: 38,
                              height: 38,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xff2563EB)
                                    : Colors.transparent,
                                borderRadius:
                                    BorderRadius.circular(10),
                              ),
                              child: Text(
                                "${date.day}",
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ),
                          );

                        }).toList(),
                      ),
                    ],
                  );
                }),
              ),

              const SizedBox(height: 30),

              ///  BUTTON
              GestureDetector(
                onTap: controller.submitRequest,
                child: Container(
                  height: 55,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xff2563EB),
                        Color(0xff1D4ED8),
                      ],
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      "Submit Request",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _arrow(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xffE5E7EB),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, size: 16),
    );
  }
}