import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bags_shop/constant.dart';
import 'package:bags_shop/modules.dart';


class ColorWithSize extends StatelessWidget {
  const ColorWithSize({
    super.key,
    required this.product,
  });

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Column(
          children: [
            Text('Color: ', style: TextStyle(
              color: product.color,
              fontSize: 12.sp,
            ),),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Colorss(
                  color: Colors.blue,
                ),
                SizedBox(width: 5.w,),
                Colorss(
                  color: Colors.grey,
                ),
                SizedBox(width: 5.w,),
                Colorss(
                  color: Colors.blueGrey,
                ),
              ],
            ),
          ],
        ),
        SizedBox(width: 100.w,),
        RichText(
            text: TextSpan(
                children: [
                  TextSpan(text: 'Size: ', style: TextStyle(
                    color: product.color,
                    fontSize: 12.sp,
                  )),
                  TextSpan(text: product.size.toString() , style: TextStyle(
                    color: product.color,
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                  ))
                ]
            )),
      ],
    );
  }
}

class Colorss extends StatelessWidget {
  const Colorss({
    super.key,required this.color,
  });
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(3),
      width: 20.w,
      height: 20.w,
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: color,
          )
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

