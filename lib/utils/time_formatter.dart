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
      return DateFormat('HH:mm a').format(date);
    } catch (e) {
      return "Invalid time";
    }
  }

  static String formatTimeCreatedAt(DateTime? date) {
    if (date == null) return "N/A";

    return DateFormat('HH:mm a').format(date);
  }

  static String convertTo24(String time) {
    final input = DateFormat("h:mm a");
    final output = DateFormat("HH:mm");
    return output.format(input.parse(time));
  }
}

