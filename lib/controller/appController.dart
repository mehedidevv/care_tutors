import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/appModel.dart';
import '../services/appServices.dart';

class AppController extends GetxController {
  final AppService _apodService = AppService();

  final Rx<AppModel?> apod = Rx<AppModel?>(null);
  final Rx<DateTime> selectedDate = DateTime.now().obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  /// Date Picker
  Future<void> pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate.value,
      firstDate: DateTime(1995, 6, 16),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF4A90D9),
              onPrimary: Colors.white,
              surface: Color(0xFF1C2B3A),
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      selectedDate.value = picked;
    }
  }

  ///API Call
  Future<void> fetchData() async {
    isLoading.value = true;
    errorMessage.value = '';
    apod.value = null;

    try {
      final result = await _apodService.fetchApod(selectedDate.value);
      apod.value = result;
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  /// Formatted Date
  String get formattedDate {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    final d = selectedDate.value;
    return '${months[d.month - 1]} ${d.day}, ${d.year}';
  }
}