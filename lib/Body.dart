import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bags_shop/constant.dart';
import 'package:bags_shop/modules.dart';
import 'package:bags_shop/modules.dart';
import 'package:bags_shop/PriceWithAsset.dart';
import 'package:bags_shop/TitleOfDetailWidget.dart';
import 'package:bags_shop/ColorWithSize.dart';
import 'package:bags_shop/Description.dart';
import 'package:bags_shop/ClickButton.dart';

class Body extends StatefulWidget {
  const Body({super.key , required this.product});
  final Product product;

  @override
  State<Body> createState() => _BodyState();
}

class _BodyState extends State<Body> {
  @override

  int counter = 0;

  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 0),
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(top: size.height * 0.3),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(20.r),
                topLeft: Radius.circular(20.r),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(top: size.height * 0.12, left: kDefaultPadding.w, right: kDefaultPadding.w),
              child: Column(
                children: [
                  ColorWithSize(product: widget.product),
                  SizedBox(height: 30.h,),
                  Description(product: widget.product),
                  SizedBox(height: 30.h,),
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            ClickButton(
                              child: Icon(Icons.add, color: widget.product.color),
                              press: (){
                                setState(() {
                                  counter ++;
                                });
                              },
                            ),
                            Text(counter.toString(), style: TextStyle(
                              fontSize: 17.sp,
                              fontWeight: FontWeight.bold,
                              color: widget.product.color,
                            ),),
                            ClickButton(
                                press: (){
                                  setState(() {
                                    if(counter>1)counter --;
                                  });
                                }, child: Icon(Icons.remove, color: widget.product.color,)),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(3),
                        margin: EdgeInsets.only(right: 10.w),
                        height: 30.h,
                        width: 30.w,
                        decoration: BoxDecoration(
                          color: widget.product.color,
                          borderRadius: BorderRadius.circular(20.r)
                        ),
                        child: Icon(Icons.favorite, color: Colors.white,),
                      ),
                    ],
                  ),
                  SizedBox(height: 30.h,),
                ],
              ),
            ),
          ),
          TitleOfDetailWidget(product: widget.product),
        ],
      ),
    );
  }
}



