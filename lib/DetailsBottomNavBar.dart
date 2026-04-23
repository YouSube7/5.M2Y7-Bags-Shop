import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bags_shop/constant.dart';
import 'package:bags_shop/modules.dart';

class DetailsBottomNavBar extends StatelessWidget {
  const DetailsBottomNavBar({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: 70.h,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: kDefaultPadding.w),
      child:  Row(
        children: [
          Container(
            width : 50.w,
            height: 50.h,
            decoration: BoxDecoration(
              color: product.color,
              borderRadius: BorderRadius.circular(15.r),
              border: Border.all(
                color: Colors.white,
              )
            ),
            child: Icon(Icons.shopping_cart, size: 20.sp, color:Colors.white,),
          ),
          SizedBox(width: 10.w,),
          Expanded(
            child: FloatingActionButton(
              onPressed: (){},
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.r),
              ),
              backgroundColor: product.color,
              child: Text('Buy Now'.toUpperCase(), style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 22.sp,
              ),),
            ),
          )
        ],
      ),
    );
  }
}
