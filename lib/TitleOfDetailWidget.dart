import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bags_shop/constant.dart';
import 'package:bags_shop/modules.dart';
import 'package:bags_shop/PriceWithAsset.dart';


class TitleOfDetailWidget extends StatelessWidget {
  const TitleOfDetailWidget({
    super.key,
    required this.product,
  });

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: kDefaultPadding.w, top: 2.h , right: kDefaultPadding.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Bags only for you!', style: TextStyle(
            color: Colors.white,
            fontSize: 15.sp,
          ),),
          Text(product.title, style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22.sp,
          ),),
          SizedBox(height: 30.h,),
          PriceWithAsset(product: product),
        ],
      ),
    );
  }
}

