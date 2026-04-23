import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:bags_shop/modules.dart';
import 'package:bags_shop/constant.dart';

class PriceWithAsset extends StatelessWidget {
  const PriceWithAsset({
    super.key,
    required this.product,
  });

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        RichText(
          text: TextSpan(
              children: [
                TextSpan(text: 'Price: ', style: TextStyle(
                  color: Colors.white,
                  fontSize: 15.sp,
                ),),
                TextSpan(text: '\$' + product.price.toString(), style: TextStyle(
                  color: Colors.white,
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                ))
              ]
          ),
        ),
        Hero(
          tag: '${product.id}',
          child: Image.asset(
            product.image,
            height: 200.h,
            width: 200.w,
          ),
        )
      ],
    );
  }
}
