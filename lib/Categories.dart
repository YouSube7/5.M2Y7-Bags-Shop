import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bags_shop/constant.dart';

class Categories extends StatefulWidget {
  const Categories({super.key});
  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
   List <String> categories = ['Bags' , 'Wathces' , 'Shoes' , 'Chains' , 'Jeans' , 'Shorts'];
   int activated = 0;

   @override
   Widget build(BuildContext context) {
     return SizedBox(
       height: 50.h,
       child: ListView.builder(
         scrollDirection: Axis.horizontal,
         itemCount: categories.length,
         itemBuilder: (context , index){
           return Padding(
             padding: EdgeInsets.only(right: 17.w),
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 InkWell(
                   onTap: (){
                     setState(() {
                       activated = index;
                     });
                   },
                   child: Text(categories[index] , style: TextStyle(
                     color: activated == index ? kTextColor : Colors.grey,
                     fontSize: 17.sp,
                   )),
                 ),
                 SizedBox(height: 0.5.w,),
                 Container(
                   height: 3.h,
                   width: 40.w,
                   color:  activated == index ? kTextColor : Colors.grey,
                 ),
               ],
             ),
           );
         },
       ),
     );
   }
}
