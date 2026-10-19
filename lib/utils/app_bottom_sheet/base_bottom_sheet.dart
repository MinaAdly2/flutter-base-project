import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/resources/app_colors.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class BaseBottomSheet extends StatelessWidget {
  const BaseBottomSheet({super.key, required this.child, this.onCloseCallBack});

  final Widget child;
  final VoidCallback? onCloseCallBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: context.edgeInsets(all: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: context.w(40),
            height: context.h(4),
            decoration: BoxDecoration(
              color: AppColors.bottomSheetDivider,
              borderRadius: BorderRadius.circular(4.r),
            ),
          ),
          Align(
            alignment: AlignmentDirectional.topEnd,
            child: GestureDetector(
              onTap: () => _onCloseTap(context),
              child: Container(
                width: context.w(32),
                height: context.h(32),
                decoration: BoxDecoration(
                  color: AppColors.bottomSheetCloseIconBackground,
                  borderRadius: BorderRadius.circular(context.r(20)),
                ),
                child: Icon(Icons.close, color: AppColors.bottomSheetCloseIcon),
              ),
            ),
          ),
          Flexible(child: child),
        ],
      ),
    );
  }

  void _onCloseTap(BuildContext context) {
    Navigator.of(context).pop();
    if (onCloseCallBack != null) {
      onCloseCallBack!();
    }
  }
}
