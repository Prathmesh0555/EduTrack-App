import 'package:intl/intl.dart';
import 'package:flutter/material.dart';


class Helpers {
  static String formatDate(DateTime date, {String format = 'dd/MM/yyyy'}) {
    return DateFormat(format).format(date);
  }

  static String formatTime(DateTime date, {String format = 'hh:mm a'}) {
    return DateFormat(format).format(date);
  }

  static String formatDateTime(DateTime date) {
    return '${formatDate(date)} at ${formatTime(date)}';
  }

  static String getDayName(DateTime date) {
    return DateFormat('EEEE').format(date);
  }

  static String getMonthName(DateTime date) {
    return DateFormat('MMMM').format(date);
  }

  static String getAbbreviatedDayName(DateTime date) {
    return DateFormat('E').format(date);
  }

  static String getAbbreviatedMonthName(DateTime date) {
    return DateFormat('MMM').format(date);
  }

  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  static String truncateWithEllipsis(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  static double calculateAttendancePercentage(List<dynamic> attendanceRecords) {
    if (attendanceRecords.isEmpty) return 0.0;

    final presentCount = attendanceRecords
        .where((record) => record['status'] == 'Present')
        .length;

    return (presentCount / attendanceRecords.length) * 100;
  }

  static String getAttendanceStatusEmoji(String status) {
    switch (status.toLowerCase()) {
      case 'present':
        return '✅';
      case 'absent':
        return '❌';
      case 'late':
        return '⏰';
      default:
        return '❓';
    }
  }

  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'present':
        return Colors.green;
      case 'absent':
        return Colors.red;
      case 'late':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}