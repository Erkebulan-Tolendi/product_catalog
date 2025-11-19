import 'package:product_catalog/src/core/constant/localization/localization.dart';
import 'package:product_catalog/src/core/utils/extensions/string_extension.dart';

class ValidatorUtil {
  const ValidatorUtil._();

  static String? emailValidator(
    String? value, {
    String? errorLabel,
    bool checkForEmptyState = true,
  }) {
    if (value == null || value.isEmpty) {
      if (!checkForEmptyState) return null;
      return errorLabel ?? Localization.currentLocalizations.requiredFieldToFillIn;
    }
    if (!value.emailValidator()) {
      return Localization.currentLocalizations.incorrectEmail;
    }

    return null;
  }

  static (String?, int?)? passwordValidator(String? value, {String? errorMessage}) {
    if (errorMessage != null) {
      return (errorMessage, 0);
    }

    if (value == null || value.isEmpty) {
      return (Localization.currentLocalizations.requiredFieldToFillIn, 0);
    }

    if (value.passwordError != null) return (value.passwordError, value.passwordStrengthLevel);

    return (null, null);
  }

  static String? passwordRepeatValidator(String? value, String? secondValue) {
    if (value == null || value.isEmpty) {
      return Localization.currentLocalizations.requiredFieldToFillIn;
    }

    if (value != secondValue) return 'Пароли не совпадают';
    return null;
  }

  static String? notEmptyFieldValidator(String? value, {String? errorLabel}) {
    if (value == null || value.isEmpty) {
      return errorLabel ?? Localization.currentLocalizations.requiredField;
    }
    return null;
  }
}
