import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bags_shop/constant.dart';
import 'package:bags_shop/modules.dart';

class ClickButton extends StatelessWidget {
  const ClickButton({
    super.key, required this.press, required this.child,
  });
  final Widget child;
  final VoidCallback press;

  @override

  Widget build(BuildContext context) {
    return RawMaterialButton(
      padding: EdgeInsets.all(5),
      onPressed: press,
      elevation: 0,
      fillColor: Colors.white,
      shape: CircleBorder(),
      constraints: BoxConstraints.tightFor(
        width: 30.w,
        height: 30.h,
      ),
      child: child,
    );
  }
}