import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class RequestController extends GetxController {

  final descriptionController = TextEditingController();

  /// 📅 التاريخ الحقيقي
  var selectedDate = DateTime.now().obs;
  var currentMonth = DateTime.now().obs;

  /// 📆 تغيير اليوم
  void selectDate(DateTime date) {
    selectedDate.value = date;
  }

  /// ⬅️ الشهر السابق
  void previousMonth() {
    currentMonth.value =
        DateTime(currentMonth.value.year, currentMonth.value.month - 1);
  }

  /// ➡️ الشهر التالي
  void nextMonth() {
    currentMonth.value =
        DateTime(currentMonth.value.year, currentMonth.value.month + 1);
  }

  /// 📅 اسم الشهر
  String getMonthYear() {
    return DateFormat.yMMMM().format(currentMonth.value);
  }

  /// 📆 أيام الشهر
  List<DateTime> getDaysInMonth() {
    final firstDay =
        DateTime(currentMonth.value.year, currentMonth.value.month, 1);

    final lastDay =
        DateTime(currentMonth.value.year, currentMonth.value.month + 1, 0);

    return List.generate(
      lastDay.day,
      (index) => DateTime(
        currentMonth.value.year,
        currentMonth.value.month,
        index + 1,
      ),
    );
  }

  /// 🚀 submit
  void submitRequest() {
    if (descriptionController.text.isEmpty) {
      Get.snackbar("Error", "Enter description");
      return;
    }

    Get.snackbar("Success", "Request Submitted");
  }

  @override
  void onClose() {
    descriptionController.dispose();
    super.onClose();
  }
}