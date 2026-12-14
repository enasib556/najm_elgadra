import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';

/// `.hrs`: + value − stepper.
class QtyStepper extends StatelessWidget {
  final String value;
  final VoidCallback onPlus;
  final VoidCallback onMinus;

  const QtyStepper({super.key, required this.value, required this.onPlus, required this.onMinus});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(3.r),
      decoration: BoxDecoration(color: AppColor.background, borderRadius: BorderRadius.circular(10.r)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Btn('+', onPlus),
          SizedBox(
            width: 40.w,
            child: Text(value, textAlign: TextAlign.center, style: AppTextStyle.font13W700),
          ),
          _Btn('−', onMinus),
        ],
      ),
    );
  }
}

class _Btn extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const _Btn(this.text, this.onTap);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 26.r,
        height: 26.r,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: AppColor.card, borderRadius: BorderRadius.circular(8.r)),
        child: Text(text, style: AppTextStyle.font14W700),
      ),
    );
  }
}
