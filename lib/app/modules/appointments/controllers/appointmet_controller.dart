import 'package:get/get.dart';

class AppointmentController extends GetxController {
  var appointments = [
    {
      "name": "Dr. Sarah Smith",
      "date": "June 15, 2024",
      "status": "Completed"
    },
    {
      "name": "Dr. John Doe",
      "date": "July 10, 2024",
      "status": "Upcoming"
    },
  ].obs;
}