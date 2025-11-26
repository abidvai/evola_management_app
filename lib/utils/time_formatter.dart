import 'package:intl/intl.dart';

class TimeFormatter {
  static String formatTime(String? timeStr) {
    if (timeStr == null || timeStr.isEmpty) return "N/A";

    try {
      // Split the string into hours, minutes, seconds
      final parts = timeStr.split(':');
      if (parts.length < 2) return "Invalid time";

      int hour = int.parse(parts[0]);
      int minute = int.parse(parts[1]);

      // Create a DateTime with today’s date (dummy date)
      DateTime date = DateTime(0, 1, 1, hour, minute);

      // Format to 12-hour
      return DateFormat('HH:mm').format(date);
    } catch (e) {
      return "Invalid time";
    }
  }

  static String formatTimeCreatedAt(DateTime? date) {
    // if (date == null) return "N/A";

    return DateFormat('HH:mm a').format(date ?? DateTime.now());
  }
  //
  // static String convertTo24(String time) {
  //   final input = DateFormat("h:mm a");
  //   final output = DateFormat("HH:mm");
  //   return output.format(input.parse(time));
  // }

  static String convertTo24(String time) {
    String clean = time.trim().toUpperCase();

    // Case 1: If contains AM/PM → convert
    if (clean.contains("AM") || clean.contains("PM")) {
      final input = DateFormat("h:mm a");
      final output = DateFormat("HH:mm");
      return output.format(input.parse(clean));
    }

    // Case 2: If already in HH:mm → return
    // e.g. "09:30" or "18:20"
    final regex24 = RegExp(r'^\d{2}:\d{2}$');
    if (regex24.hasMatch(clean)) {
      return clean;
    }

    // Case 3: if "9:30" (no leading zero)
    final regexShort = RegExp(r'^\d{1}:\d{2}$');
    if (regexShort.hasMatch(clean)) {
      return "0$clean";  // convert 9:30 → 09:30
    }

    throw FormatException("Invalid time format: $time");
  }
}

