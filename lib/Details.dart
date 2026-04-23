import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bags_shop/constant.dart';
import 'package:bags_shop/modules.dart';
import 'package:bags_shop/Body.dart';
import 'package:bags_shop/DetailsBottomNavBar.dart';

class Details extends StatelessWidget {
  const Details({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: product.color,
      appBar: buildAppBar(context),
      body: Body(
        product : product,
      ),
      bottomNavigationBar: DetailsBottomNavBar(
        product : product,
      ),
    );
  }
  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: product.color,
      leading: InkWell(
        onTap: (){
          Navigator.of(context).pop();
        },
        child: Icon(
          Icons.arrow_back,
          size: 20.sp,
          color: Colors.white,
        ),
      ),
      actions: [
        Padding(
          padding: EdgeInsets.only(right: kDefaultPadding.w),
          child: Row(
            children: [
              Icon(
                Icons.search,
                size: 20.sp,
                color: Colors.white,
              ),
              SizedBox(width: kDefaultPadding.w,),
              Icon(
                Icons.shopping_cart,
                size: 20.sp,
                color: Colors.white,
              ),
              SizedBox(height: 1.h,)
            ],
          ),
        ),
      ],
    );
  }
}
