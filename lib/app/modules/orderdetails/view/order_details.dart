import 'package:flutter/material.dart';

class OrderDetailsView extends StatelessWidget {
  const OrderDetailsView({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xffF7F7F7),

      appBar: AppBar(
        title: const Text("Order Details"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [

            Text(
              "Order ID: #PR-MED-001",
              style: TextStyle(fontSize: 16),
            ),

            SizedBox(height: 10),

            Text(
              "Status: Under Review",
              style: TextStyle(fontSize: 16),
            ),

            SizedBox(height: 10),

            Text(
              "Patient: Ahmed Khaled",
              style: TextStyle(fontSize: 16),
            ),

            SizedBox(height: 10),

            Text(
              "Location: Cairo",
              style: TextStyle(fontSize: 16),
            ),

          ],
        ),
      ),
    );
  }
}