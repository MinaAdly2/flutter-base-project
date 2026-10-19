import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/extensions/screen_sizer_extension.dart';
import 'package:flutter_base_project/core/resources/app_colors.dart';
import 'package:flutter_base_project/core/widgets/bottom_sheet/base_bottom_sheet.dart';

class AppBottomSheet {
  static Future<void> openAppBottomSheet({
    required BuildContext context,
    required Widget child,
    double? maxHight,
    bool? isScrollControlled,
    VoidCallback? onCloseCallBack,
    bool withPadding = false,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.white,
      isScrollControlled: isScrollControlled ?? false,
      constraints: BoxConstraints(maxHeight: maxHight ?? context.height * 0.9),
      builder: (context) {
        return Padding(
          padding: withPadding
              ? EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                )
              : EdgeInsets.zero,
          child: BaseBottomSheet(
            onCloseCallBack: onCloseCallBack,
            child: child,
          ),
        );
      },
    );
  }
}
