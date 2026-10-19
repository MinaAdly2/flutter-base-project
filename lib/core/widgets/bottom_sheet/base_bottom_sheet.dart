import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/resources/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BaseBottomSheet extends StatelessWidget {
  const BaseBottomSheet({super.key, required this.child, this.onCloseCallBack});

  final Widget child;
  final VoidCallback? onCloseCallBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40.w,
            height: 4.h,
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
                width: 32.w,
                height: 32.h,
                decoration: BoxDecoration(
                  color: AppColors.bottomSheetCloseIconBackground,
                  borderRadius: BorderRadius.circular(20.r),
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
