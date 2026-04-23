import 'package:bags_shop/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bags_shop/constant.dart';
import 'package:bags_shop/Categories.dart';
import 'package:bags_shop/ItemWidget.dart';
import 'package:bags_shop/modules.dart';
import 'package:bags_shop/Details.dart';

class MainScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: buildAppBar(),
      body: Padding(
          padding: EdgeInsets.symmetric(horizontal: kDefaultPadding.w, vertical: 2.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('MAN', style: Theme.of(context)
                .textTheme
                .headlineLarge!
                .copyWith(fontWeight: FontWeight.bold , color: kTextColor),
                ),
              Categories(),
              SizedBox(
                height: 500.h,
                child: GridView.builder(
                  scrollDirection: Axis.vertical,
                  itemCount: product.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                  ),
                  itemBuilder: (context, index) => ItemWidget(
                    product : product[index],
                    press : (){
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => Details(
                          product : product[index],
                        ))
                      );
                    }
                  ),
                ),
              )
            ],
          ),
        ),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      leading: Icon(
        Icons.arrow_back,
        size: 20.sp,
      ),
      actions: [
        Padding(
          padding: EdgeInsets.only(right: kDefaultPadding.w),
          child: Row(
            children: [
              Icon(
                Icons.search,
                size: 20.sp,
              ),
              SizedBox(width: kDefaultPadding.w,),
              Icon(
                Icons.shopping_cart,
                size: 20.sp,
              ),
              SizedBox(height: 1.h,)
            ],
          ),
        ),
      ],
    );
  }
}
