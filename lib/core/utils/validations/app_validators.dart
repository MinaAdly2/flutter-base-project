import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/extensions/localization_extension.dart';
import 'package:flutter_base_project/core/locale/localization_keys.dart';
import 'package:flutter_base_project/core/utils/validations/validation_rules.dart';

mixin AppValidators {
  String? textValidator(BuildContext context, String? value) {
    final ValidationState validationState = ValidationRules.validateText(value);
    switch (validationState) {
      case ValidationState.empty:
        return context.tr(LocalizationKeys.required);
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.wrongFormat);
      case ValidationState.valid:
        return null;
    }
  }

  String? textValidatorWithLength(BuildContext context, String? value) {
    final ValidationState validationState =
        ValidationRules.validateTextWithLength(value);
    switch (validationState) {
      case ValidationState.empty:
        return context.tr(LocalizationKeys.required);
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.wrongFormat);
      case ValidationState.valid:
        return null;
    }
  }

  String? iBANValidator(BuildContext context, String? value) {
    final ValidationState validationState = ValidationRules.validateIBAN(value);
    switch (validationState) {
      case ValidationState.empty:
        return context.tr(LocalizationKeys.required);
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.wrongFormat);
      case ValidationState.valid:
        return null;
    }
  }

  String? numberValidator(BuildContext context, String? value) {
    final ValidationState validationState = ValidationRules.validateNumber(
      value,
    );
    switch (validationState) {
      case ValidationState.empty:
        return context.tr(LocalizationKeys.required);
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.wrongFormat);
      case ValidationState.valid:
        return null;
    }
  }

  String? numberValidatorWithMinNumber(
    BuildContext context,
    String? value,
    int minNumber,
  ) {
    final ValidationState validationState =
        ValidationRules.validateNumberWithMinNumber(value, minNumber);
    switch (validationState) {
      case ValidationState.empty:
        return context.tr(LocalizationKeys.required);
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.wrongFormat);
      case ValidationState.valid:
        return null;
    }
  }

  String? numberValidatorWithLength({
    required BuildContext context,
    String? value,
    required int length,
  }) {
    final ValidationState validationState =
        ValidationRules.validateNumberWithLength(value, length: length);
    switch (validationState) {
      case ValidationState.empty:
        return context.tr(LocalizationKeys.required);
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.wrongFormat);
      case ValidationState.valid:
        return null;
    }
  }

  String? nationalIdValidator(BuildContext context, String? value) {
    final ValidationState validationState =
        ValidationRules.validateNumberWithLength(value, length: 14);
    switch (validationState) {
      case ValidationState.empty:
        return context.tr(LocalizationKeys.required);
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.wrongFormat);
      case ValidationState.valid:
        return null;
    }
  }

  String? decimalNumberValidator(BuildContext context, String? value) {
    final ValidationState validationState = ValidationRules.validateDecimal(
      value,
    );
    switch (validationState) {
      case ValidationState.empty:
        return context.tr(LocalizationKeys.required);
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.wrongFormat);
      case ValidationState.valid:
        return null;
    }
  }

  String? validateNumberRange(
    BuildContext context,
    String? value, {
    int min = 1,
    int max = 100,
  }) {
    final ValidationState validationState = ValidationRules.validateNumberRange(
      value,
      min: min,
      max: max,
    );
    switch (validationState) {
      case ValidationState.empty:
        return context.tr(LocalizationKeys.required);
      case ValidationState.formatting:
        return "${context.tr(LocalizationKeys.enterNumberlessThan)} $max";
      case ValidationState.valid:
        return null;
    }
  }

  String? emailOrPhoneNumberValidator(BuildContext context, String? value) {
    final ValidationState validationState =
        ValidationRules.validateEmailOrPhoneNumber(value);
    switch (validationState) {
      case ValidationState.empty:
        return context.tr(LocalizationKeys.required);
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.emailInvalid);
      case ValidationState.valid:
        return null;
    }
  }

  String? emailValidator(BuildContext context, String? value) {
    final ValidationState validationState = ValidationRules.validateEmail(
      value,
    );
    switch (validationState) {
      case ValidationState.empty:
        return context.tr(LocalizationKeys.required);
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.emailInvalid);
      case ValidationState.valid:
        return null;
    }
  }

  String? phoneNumberValidator(BuildContext context, String? value) {
    final ValidationState validationState = ValidationRules.validatePhoneNumber(
      value,
      length: 11,
    );
    switch (validationState) {
      case ValidationState.empty:
        return context.tr(LocalizationKeys.required);
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.phoneNumberInvalid);
      case ValidationState.valid:
        return null;
    }
  }

  String? phoneNumberNotRequiredValidator(BuildContext context, String? value) {
    final ValidationState validationState = ValidationRules.validatePhoneNumber(
      value,
      length: 11,
    );
    switch (validationState) {
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.phoneNumberInvalid);
      case ValidationState.valid:
      case ValidationState.empty:
        return null;
    }
  }

  String? confirmPasswordValidator(
    BuildContext context,
    String? value,
    String password,
  ) {
    final ValidationState validationState =
        ValidationRules.validateTextWithText(value, password);
    switch (validationState) {
      case ValidationState.empty:
        return context.tr(LocalizationKeys.required);
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.passwordMatch);
      case ValidationState.valid:
        return null;
    }
  }

  String? passwordValidator(BuildContext context, String? value) {
    final ValidationState validationState = ValidationRules.validatePassword(
      value,
    );
    switch (validationState) {
      case ValidationState.empty:
        return context.tr(LocalizationKeys.required);
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.wrongFormat);
      case ValidationState.valid:
        return null;
    }
  }

  String? fullNameValidator(BuildContext context, String? value) {
    final ValidationState validationState = ValidationRules.validateName(value);
    switch (validationState) {
      case ValidationState.empty:
        return context.tr(LocalizationKeys.required);
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.nameInvalid);
      case ValidationState.valid:
        return null;
    }
  }

  String? otpValidator(BuildContext context, String? value) {
    final ValidationState validationState =
        ValidationRules.validateNumberWithLength(value, length: 4);
    switch (validationState) {
      case ValidationState.empty:
        return context.tr(LocalizationKeys.required);
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.checkOtpCode);
      case ValidationState.valid:
        return null;
    }
  }
}
