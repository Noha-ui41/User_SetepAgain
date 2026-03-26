
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_stepagin/app/modules/navbar/bottom_navbar.dart';

class TrackingView extends StatelessWidget {
  const TrackingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),
      bottomNavigationBar: CustomBottomNavBar(currentIndex: 3),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [

              ///  HEADER
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const Icon(Icons.arrow_back),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        "Order Tracking",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                ],
              ),

              const SizedBox(height: 20),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [

                      /// CARD
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [

                                Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: const [
                                    Text(
                                      "CURRENT STATUS",
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 12,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "In Factory",
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),

                                CircleAvatar(
                                  radius: 22,
                                  backgroundColor:
                                      Color(0xffEEF2FF),
                                  child: Icon(
                                    Icons.precision_manufacturing,
                                    color: Color(0xff2563EB),
                                  ),
                                )
                              ],
                            ),

                            const SizedBox(height: 14),

                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: const [
                                Text("Manufacturing Progress"),
                                Text("75%"),
                              ],
                            ),

                            const SizedBox(height: 8),

                            ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(10),
                              child: LinearProgressIndicator(
                                value: 0.75,
                                minHeight: 8,
                                backgroundColor:
                                    Color(0xffE5E7EB),
                                color: Color(0xff2563EB),
                              ),
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              "Estimated completion: Oct 25, 2023",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      /// 🔵 TIMELINE
                      _step(
                        title: "Under Review",
                        date: "Completed Oct 12",
                        desc:
                            "Initial scan and measurements verified",
                        isDone: true,
                      ),

                      _step(
                        title: "Doctor Approved",
                        date: "Completed Oct 14",
                        desc:
                            "Medical clearance received from Dr. Smith",
                        isDone: true,
                      ),

                      _step(
                        title: "With Technician",
                        date: "Completed Oct 18",
                        desc:
                            "Design blueprints finalized by engineering team",
                        isDone: true,
                      ),

                      _currentStep(),

                      _step(
                        title: "Ready for Pickup",
                        date: "Estimated Oct 25",
                        desc: "",
                        isDone: false,
                        isLast: true,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  ///  STEP DONE
  Widget _step({
    required String title,
    required String date,
    required String desc,
    required bool isDone,
    bool isLast = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// line + circle
        Column(
          children: [
            Container(
              width: 2,
              height: 10,
              color: Colors.transparent,
            ),

            Container(
              width: 30,
              height: 30,
              decoration: const BoxDecoration(
                color: Color(0xff2563EB),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check,
                  color: Colors.white, size: 18),
            ),

            if (!isLast)
              Container(
                width: 2,
                height: 70,
                color: Color(0xffE5E7EB),
              ),
          ],
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),

                Text(
                  date,
                  style: const TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 4),

                Text(
                  desc,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  ///  CURRENT STEP
  Widget _currentStep() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Column(
          children: [

            Container(width: 2, height: 10, color: Colors.transparent),

            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Color(0xff2563EB),
                  width: 2,
                ),
              ),
              child: const Icon(
                Icons.precision_manufacturing,
                size: 16,
                color: Color(0xff2563EB),
              ),
            ),

            Container(
              width: 2,
              height: 90,
              color: Color(0xffE5E7EB),
            ),
          ],
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                "In Factory",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const Text(
                "In Progress",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 10),

              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xffEEF2FF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Text(
                  "Your prosthetic is currently being assembled \n using high-grade titanium and carbon fiber \n components.",
                ),
              ),

              const SizedBox(height: 12),

              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 18, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xff2563EB),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Text(
                    "Track My Order",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        )
      ],
    );
  }
}