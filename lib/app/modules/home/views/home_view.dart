
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_stepagin/app/modules/navbar/bottom_navbar.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F5F9),
      bottomNavigationBar: CustomBottomNavBar(currentIndex: 0),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Row(
                        children: [

                          const CircleAvatar(
                            radius: 18,
                            backgroundImage:
                                AssetImage("assets/images/doc.jpeg"),
                          ),

                          const SizedBox(width: 10),

                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "WELCOME BACK",
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey,
                                  ),
                                ),
                                Text(
                                  "Alex Smith",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          
                          

                          /// SEARCH ICON
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xffF1F3F6),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.search, size: 20),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),

              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                       borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(10),
                      ),
                      child: Image.asset(
                        "assets/images/header_photo.jpeg",
                        height: 160,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    ///  DETAILS
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          /// ACTIVE
                          Row(
                            children: const [
                              CircleAvatar(
                                radius: 4,
                                backgroundColor: Color(0xffF5A623),
                              ),
                              SizedBox(width: 6),
                              Text(
                                "ACTIVE ORDER",
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          const Text(
                            "Latest Order Status: Under Review",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [

                              const Text(
                                "Prosthetic Limb Case #4829",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),

                              /// DETAILS BUTTON
                              GestureDetector(
                                onTap: () {
                                  Get.to(() => const Scaffold(
                                        body: Center(
                                          child: Text("Details Page"),
                                        ),
                                      ));
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: const Color(0xffE8EDFB),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text(
                                    "Details",
                                    style: TextStyle(
                                      color: Color(0xff3B5EDF),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 14),

                          ///  BUTTON
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Get.offNamed("/request");
                              },
                              icon: const Icon(Icons.add_circle_outline, size: 18, color: Colors.white,),
                              label: const Text("Create New Order",style: TextStyle(color: Colors.white),),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xff2F5BDB),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// QUICK SUMMARY
              const Text(
                "Quick Summary",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  _summaryCard(
                    icon: Icons.calendar_today,
                    color: const Color(0xff4A90E2),
                    title: "Days Since Fitting",
                    value: "14",
                  ),
                  const SizedBox(width: 10),
                  _summaryCard(
                    icon: Icons.event,
                    color: const Color(0xff2ECC71),
                    title: "Next Appointment",
                    value: "Oct 24",
                  ),
                ],
              ),

              const SizedBox(height: 20),

              ///  RECENT UPDATES
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("Recent Updates",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text("See All",
                      style: TextStyle(color: Color(0xff3B5EDF))),
                ],
              ),

              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(15), ),
                  border: Border.all(color: Color.fromARGB(255, 122, 147, 240), width: 1),
                  color: const Color(0xffEEF3FF),
                  
                ),
                child: Row(
                  children: [
                    Container(
                      
                      padding: const EdgeInsets.all(10),
                      decoration:  BoxDecoration(
                       
                        color: Color(0xff3B5EDF),
                        
                      ),
                      child: const Icon(Icons.notifications,
                          color: Colors.white, size: 18),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("New message from Dr. Miller"),
                          SizedBox(height: 10),
                          Text(
                            "\"Your measurements for the socket fit have \n been approved approved...\"",
                            style: TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "2 HOURS AGO",
                            style: TextStyle(fontSize: 10, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  Widget _summaryCard({
    required IconData icon,
    required Color color,
    required String title,
    required String value,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(height: 10),
            Text(title,
                style: const TextStyle(fontSize: 11, color: Colors.grey)),
            const SizedBox(height: 4),
            Text(value,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}