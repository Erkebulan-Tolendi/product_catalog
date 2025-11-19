import 'package:intl/intl.dart';

/// Extension on nullable [num] to provide formatting utilities.
extension IntegerExtension on num? {
  /// Formats the number as a price string with a currency symbol.
  ///
  /// Returns an empty string if the number is `null`.
  /// The number is formatted with spaces as thousand separators and
  /// appended with the currency symbol '₸'.
  String priceFormat() {
    if (this == null) {
      return '';
    }
    final priceFormatter = NumberFormat();

    return '${priceFormatter.format(this).replaceAll(',', ' ')} ₸';
  }

  /// Formats the number with thousand separators.
  ///
  /// Returns an empty string if the number is `null`.
  /// The number is formatted with spaces as thousand separators.
  String thousandFormat() {
    if (this == null) {
      return '';
    }
    final priceFormatter = NumberFormat();

    return priceFormatter.format(this).replaceAll(',', ' ');
  }

  /// Formats the number as a time string in 'mm : ss' format.
  ///
  /// Returns an empty string if the number is `null`.
  /// The number is interpreted as total seconds and converted into minutes and seconds.
  /// Minutes and seconds are padded with a leading zero if necessary.
  String formattedTime() {
    if (this == null) return '';

    final sec = this! % 60;
    final min = (this! / 60).floor();
    final minute = min.toString().length <= 1 ? '0$min' : '$min';
    final second = sec.toString().length <= 1 ? '0$sec' : '$sec';
    return '$minute:$second';
  }

  /// Formats the number as a time string in '1 час 40 минут' format.
  String formattedTimeHoursAndMin() {
    if (this == null) return '';

    final min = this! % 60;
    final h = (this! / 60).floor();
    final hours = h == 0 ? '' : '$h час ';
    final minute = min == 0 ? '' : '$min минут';
    return '$hours$minute';
  }
}
