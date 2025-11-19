import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/env/env.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

/// Common extensions for [String]
extension StringExtension on String {
  /// Returns a new string with the first [length] characters of this string.
  String limit(int length) => length < this.length ? substring(0, length) : this;

  /// Validates whether the string matches the email pattern.
  bool emailValidator() => RegExp(
    r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
  ).hasMatch(this);

  /// Calculate the number of lines of text by given constraints
  int getNumberOfLinesByConstraint(BoxConstraints constraints) {
    final span = TextSpan(text: this);
    final tp = TextPainter(text: span, textDirection: TextDirection.ltr);
    tp.layout(maxWidth: constraints.maxWidth);
    final numLines = tp.computeLineMetrics().length;

    return numLines;
  }
}

/// Extensions for nullable [String] to provide utility functions.
extension StringNullableExtension on String? {
  /// Capitalizes the first letter of the string.
  String capitalize() {
    if (this == null || this!.isEmpty || this!.length < 2) return '';

    return '${this![0].toUpperCase()}${this!.substring(1)}';
  }

  /// Checks whether the string is a valid link to the image.
  String? handleImageStringNullable() {
    if (this != null && this!.contains('http')) {
      return this!;
    }

    if (this != null && this!.isNotEmpty) {
      return '${Env.apiUrl}$this';
    }

    return null;
  }
}

extension PasswordValidator on String {
  bool get hasLowerCase => contains(RegExp('[a-z]'));
  bool get hasUpperCase => contains(RegExp('[A-Z]'));
  bool get hasDigit => contains(RegExp(r'\d'));
  bool get hasSpecialCharacter => contains(RegExp(r'[!@#\$%&*]'));

  String? get passwordError {
    if (length < 8) return "Минимум 8 символов";
    // if (!hasLowerCase) return "Password must contain at least one lowercase letter.";
    if (!hasUpperCase) return "Добавьте заглавные буквы";
    if (!hasDigit) return "Попробуйте добавить цифры";
    if (!hasSpecialCharacter) return "Добавьте специальные символы";
    return null;
  }

  int? get passwordStrengthLevel {
    if (length < 8) return 1;
    // if (!hasLowerCase) return 1;
    if (!hasUpperCase) return 2;
    if (!hasDigit) return 2;
    if (!hasSpecialCharacter) return 2;
    return null;
  }

  bool get isValidPassword => passwordError == null;
}

extension StringListExtension on List<String>? {
  /// Returns one combined String with commas from list
  /// If List is null or empty returns empty string
  /// [maxLength] is optional param if need limit in words
  String generateFieldWithCommas({int? maxLength}) {
    if (this == null) return '';
    if (this!.isEmpty) return '';
    final StringBuffer stringBuffer = StringBuffer();
    final int len = ((maxLength ?? this!.length) > this!.length ? this!.length : (maxLength ?? this!.length));
    for (var i = 0; i < len; i++) {
      if (this![i].isNotEmpty) {
        stringBuffer.write(this![i]);
        if (len - 1 != i) stringBuffer.write(', ');
      }
    }
    return stringBuffer.toString();
  }

  String multiselectFilterLaber() {
    final StringBuffer stringBuffer = StringBuffer();
    if (this == null) return '';
    if (this!.isNotEmpty) {
      stringBuffer.write(this!.first);
    }
    if (this!.length > 1) {
      stringBuffer.write(', +${this!.length - 1}');
    }
    return stringBuffer.toString();
  }
}

extension OrderStatusX on String? {
  String get displayName {
    switch (this) {
      case 'active':
        return 'АКТИВНЫЙ ЗАКАЗ';
      case 'cancelled':
        return 'ОТМЕНЕН';
      case 'completed':
        return 'ВРУЧЕН';
      case _:
        return 'НЕИЗВЕСТНЫЙ СТАТУС';
    }
  }

  Color getColor(BuildContext context) {
    switch (this) {
      case 'active':
        return AppColors.blueCompleted;
      case 'cancelled':
        return AppColors.greyCanceled;
      case 'completed':
        return AppColors.primaryGreen;
      case _:
        return AppColors.base200;
    }
  }

  Color getTextColor(BuildContext context) {
    switch (this) {
      case 'active':
        return AppColors.primary500;
      case 'cancelled':
        return AppColors.black;
      case 'completed':
        return AppColors.success700;
      case _:
        return AppColors.black;
    }
  }

  String getStatusText() {
    switch (this) {
      case 'active':
        return 'Активный';
      case 'cancelled':
        return 'Отменен';
      case 'completed':
        return 'Вручен';
      case _:
        return '';
    }
  }

  String getStatusHistoryText() {
    switch (this) {
      case 'new':
        return 'Заявка оформлена';
      case 'on_way':
        return 'В пути к получателю';
      case 'completed':
        return 'Завершено';
      case 'cancelled':
        return 'Отменен';
      case _:
        return '';
    }
  }
}
