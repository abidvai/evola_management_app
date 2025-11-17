import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateFormatter {
  // Format: Mar 25, 2025
  static String formatDate(DateTime? date) {
    if (date == null) return "N/A"; // fallback if null
    return DateFormat('MMM dd, yyyy').format(date);
  }

  // Format: 03:00 PM
  static String formatTime(DateTime? date) {
    if (date == null) return "N/A"; // fallback if null
    return DateFormat('HH:mm a').format(date);
  }

  // Full format: Mar 25, 2025 03:00 PM
  static String formatDateTime(DateTime? date) {
    if (date == null) return "N/A"; // fallback if null
    return DateFormat('MMM dd, yyyy hh:mm a').format(date);
  }

  static String backendDate(DateTime? date) {
    if (date == null) return "";
    return DateFormat('yyyy-MM-dd').format(date); // YYYY-MM-DD
  }

  static String backendTime(TimeOfDay? time) {
    if (time == null) return "";
    final now = DateTime.now();
    final dateTime = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat('HH:mm').format(dateTime); // 24-hour HH:mm
  }
}
