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
    return DateFormat('hh:mm a').format(date);
  }

  // Full format: Mar 25, 2025 03:00 PM
  static String formatDateTime(DateTime? date) {
    if (date == null) return "N/A"; // fallback if null
    return DateFormat('MMM dd, yyyy hh:mm a').format(date);
  }
}
