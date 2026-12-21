import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';


ThemeData lightMode = ThemeData(
  scaffoldBackgroundColor: Color(0xFFF6F7F9),
  useMaterial3: true,
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    primaryContainer: Color(0xFFFFFFFF),
    secondary: Color(0xff3A4640),
  ),
  appBarTheme: AppBarTheme(
    centerTitle: true,
    backgroundColor: Color(0xFFF6F7F9),
    iconTheme: IconThemeData(color: Colors.black),
    titleTextStyle: TextStyle(color: Colors.black, fontSize: 20.sp),
  ),
  textTheme: TextTheme(
    displayLarge: TextStyle(
      fontSize: 32.sp,
      fontWeight: FontWeight.w400,
      color: Color(0xff161F1B),
    ),
    displayMedium: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 28.sp,
      color: Color(0xff161F1B),
    ),
    displaySmall: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 24.sp,
      color: Color(0xff161F1B),
    ),
    titleSmall: TextStyle(
      color: Color(0xff3A4640),
      fontSize: 14.sp,
      fontWeight: FontWeight.w400,
    ),
    titleMedium: TextStyle(
      color: Color(0xff3A4640),
      fontSize: 16.sp,
      fontWeight: FontWeight.w400,
    ),
    // for done task
    titleLarge: TextStyle(
      color: Color(0xff6A6A6A),
      fontSize: 16.sp,
      decoration: TextDecoration.lineThrough,
      decorationColor: Color(0xff49454F),
      overflow: TextOverflow.ellipsis,
      fontWeight: FontWeight.w400,
    ),
    labelLarge: TextStyle(
      fontSize: 20.sp,
      color: Color(0xff161F1B),
      fontWeight: FontWeight.w500,
    ),
    labelMedium: TextStyle(color: Color(0xff3A4640), fontSize: 16.sp),
    labelSmall: TextStyle(
      fontSize: 14.sp,
      color: Color(0xff3A4640),
      fontWeight: FontWeight.w400,
    ),
  ),
  inputDecorationTheme: InputDecorationThemeData(
    hintStyle: TextStyle(color: Color(0xff9E9E9E)),
    filled: true,
    fillColor: Color(0xffFFFFFF),
    focusColor: Color(0xffD1DAD6),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Color(0xffD1DAD6)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Color(0xffD1DAD6)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Color(0xffD1DAD6)),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: ButtonStyle(
      foregroundColor: WidgetStateProperty.all(Colors.black)
    )
  ),
  checkboxTheme: CheckboxThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(4),
    ),
    side: BorderSide(color: Color(0xFFD1DAD6), width: 2),
  ),
  listTileTheme: ListTileThemeData(
    titleTextStyle: TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.w400,
      color: Color(0xff161F1B),
    ),
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Color(0xFFF6F7F9),
    type: BottomNavigationBarType.fixed,
    selectedItemColor: Color(0xff14A662),
    unselectedItemColor: Color(0xff3A4640),
  ),
  splashFactory: NoSplash.splashFactory,
  popupMenuTheme: PopupMenuThemeData(
    color: Color(0xFFF6F7F9),
    shape: RoundedRectangleBorder(
       borderRadius: BorderRadius.circular(16)
    ),labelTextStyle: WidgetStateProperty.all(
    TextStyle(
      fontSize: 16.sp,
      color: Colors.black,
      fontWeight: FontWeight.w400
    )
  )
  )
);
