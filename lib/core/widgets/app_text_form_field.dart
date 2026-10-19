import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_base_project/core/extensions/theme_extension.dart';
import 'package:flutter_base_project/core/resources/app_colors.dart';

// ignore: must_be_immutable
class AppTextFormField extends StatefulWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final bool isPassword;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final bool enabled;
  final bool obscureText;
  final void Function(String?)? onSaved;
  final void Function(String?)? onFieldSubmitted;
  final void Function(String)? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  final TextDirection? textDirection;
  final TextCapitalization textCapitalization;
  final Iterable<String>? autofillHints;
  Color? enableBorderColor;
  Color? fillColor;
  Color? focusBorderColor;
  double? borderRadius;
  Color? hintColor;
  bool readOnly;
  final void Function()? onSearchFieldTap;

  AppTextFormField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.isPassword = false,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.done,
    this.enabled = true,
    this.obscureText = false,
    this.inputFormatters,
    this.textDirection,
    this.textCapitalization = TextCapitalization.none,
    this.autofillHints,
    this.onSaved,
    this.onFieldSubmitted,
    this.onChanged,
    this.enableBorderColor,
    this.borderRadius,
    this.fillColor,
    this.focusBorderColor,
    this.hintColor,
    this.readOnly = false,
    this.onSearchFieldTap,
  });

  @override
  State<AppTextFormField> createState() => _AppTextFormFieldState();
}

class _AppTextFormFieldState extends State<AppTextFormField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: widget.onSearchFieldTap,
      readOnly: widget.readOnly,
      controller: widget.controller,
      obscureText: widget.isPassword ? _obscureText : widget.obscureText,
      keyboardType: widget.keyboardType,
      inputFormatters: widget.inputFormatters,
      textDirection: widget.textDirection,
      textCapitalization: widget.textCapitalization,
      autofillHints: widget.autofillHints,
      textInputAction: widget.textInputAction,
      validator: widget.validator,
      enabled: widget.enabled,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onFieldSubmitted,
      onSaved: widget.onSaved,

      decoration: InputDecoration(
        fillColor: widget.fillColor,
        filled: widget.fillColor != null ? true : false,
        enabledBorder: textFormFieldEnabledBorder,
        errorBorder: textFormFieldErrorBorder,
        focusedErrorBorder: textFormFieldFocusErrorBorder,
        focusedBorder: textFormFieldFocusBorder,
        disabledBorder: textFormFieldDisabledBorder,
        border: const OutlineInputBorder(),

        hintText: widget.hintText,

        labelText: widget.labelText,
        labelStyle: context.textTheme.bodyMedium?.copyWith(
          color: AppColors.grey,
        ),
        floatingLabelStyle: context.textTheme.labelSmall?.copyWith(
          color: AppColors.grey,
        ),
        hintStyle: context.textTheme.bodyMedium?.copyWith(
          color: widget.hintColor ?? AppColors.grey,
        ),
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  _obscureText
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
              )
            : widget.suffixIcon,
      ),
    );
  }

  OutlineInputBorder get textFormFieldEnabledBorder => OutlineInputBorder(
    borderRadius: BorderRadius.circular(widget.borderRadius ?? 16),
    borderSide: BorderSide(
      color: widget.enableBorderColor ?? AppColors.enabledAppFormFieldBorder,
      width: 1,
    ),
  );
  OutlineInputBorder get textFormFieldDisabledBorder => OutlineInputBorder(
    borderRadius: BorderRadius.circular(widget.borderRadius ?? 16),
    borderSide: BorderSide(
      color: widget.enableBorderColor ?? AppColors.enabledAppFormFieldBorder,
      width: 1,
    ),
  );
  OutlineInputBorder get textFormFieldErrorBorder => OutlineInputBorder(
    borderRadius: BorderRadius.circular(widget.borderRadius ?? 16),
    borderSide: const BorderSide(
      color: AppColors.formFieldErrorBorder,
      width: 1,
    ),
  );

  OutlineInputBorder get textFormFieldFocusBorder => OutlineInputBorder(
    borderRadius: BorderRadius.circular(widget.borderRadius ?? 16),
    borderSide: BorderSide(
      color: widget.focusBorderColor ?? AppColors.formFieldFocusBorder,
      width: 1,
    ),
  );

  OutlineInputBorder get textFormFieldFocusErrorBorder => OutlineInputBorder(
    borderRadius: BorderRadius.circular(widget.borderRadius ?? 16),
    borderSide: const BorderSide(
      color: AppColors.formFieldErrorBorder,
      width: 1,
    ),
  );
}
