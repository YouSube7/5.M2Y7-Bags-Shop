import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bags_shop/constant.dart';
import 'package:bags_shop/modules.dart';



class Description extends StatelessWidget {
  const Description({
    super.key,
    required this.product,
  });

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Text(
      textAlign: TextAlign.center,
      product.description,
      style: TextStyle(
        color: product.color,
        fontSize: 12.sp,
        height: 0.85.h,
      ),);
  }
}

