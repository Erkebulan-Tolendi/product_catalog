import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:product_catalog/src/core/utils/extensions/context_extension.dart';

/// Extension on [DateTime] to provide formatting utilities.
extension DateTimeExtension on DateTime {
  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }

  String dayWithMonthAndWeekDay(BuildContext context) {
    // Example
    // 17 мая, Cр
    return DateFormat('d MMMM, EEE.', context.currentLocale.languageCode).format(this);
  
  }

  String convertDate(String dateString) {
    final DateTime dateTime = DateFormat('yyyy-MM-dd').parse(dateString);

    return DateFormat('dd MMMM, yyyy г', 'ru_RU').format(dateTime);
  }
}
