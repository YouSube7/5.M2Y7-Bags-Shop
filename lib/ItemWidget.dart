import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bags_shop/constant.dart';
import 'package:bags_shop/modules.dart';


class ItemWidget extends StatelessWidget {
  const ItemWidget({super.key , required this.product, required this.press});
  final Product product;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: press,
          child: Column(
            children: [
              Container(
                height: 150.h,
                width: 140.w,
                decoration: BoxDecoration(
                  color: product.color,
                  borderRadius: BorderRadius.circular(20.r)
                ),
                child: Hero(
                    tag : '${product.id}',
                    child: Image.asset(product.image)),
              ),
              Text('\$${product.price}' , style: TextStyle(
                color: Colors.black54,
                fontWeight: FontWeight.bold,
                fontSize: 20.sp,
              ),),
              Text(product.title, style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.bold,
                color: product.color,
              ),),
            ],
        )
      );
  }
}
