import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bags_shop/MainScreen.dart';

void main() => runApp(ScreenUtilInit(
  designSize: Size(360,690),
  minTextAdapt: true,
  splitScreenMode: true,
  builder: (context, child) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      visualDensity: VisualDensity.adaptivePlatformDensity,
    ),
    home: MainScreen(),
  ),
));