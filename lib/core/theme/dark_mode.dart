import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';


ThemeData darkMode = ThemeData(
  scaffoldBackgroundColor: Color(0xFF181818),
  useMaterial3: true,
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    primaryContainer: Color(0xff282828),
    secondary: Color(0xffC6C6C6),
  ),
  appBarTheme: AppBarTheme(
    centerTitle: true,
    backgroundColor: Color(0xFF181818),
    iconTheme: IconThemeData(color: Colors.white),
    titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
  ),
  textTheme: TextTheme(
    displayLarge: TextStyle(
      fontSize: 32.sp,
      fontWeight: FontWeight.w400,
      color: Color(0xffFFFCFC),
    ),
    displayMedium: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 28.sp,
      color: Color(0xffFFFCFC),
    ),
    displaySmall: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 24.sp,
      color: Color(0xffFFFCFC),
    ),
    titleSmall: TextStyle(
      color: Color(0xffC6C6C6),
      fontSize: 14.sp,
      fontWeight: FontWeight.w400,
    ),
    titleMedium: TextStyle(
      color: Color(0xffFFFCFC),
      fontSize: 16.sp,
      fontWeight: FontWeight.w400,
    ),
    // for done task
    titleLarge: TextStyle(
      color: Color(0xffA0A0A0),
      fontSize: 16.sp,
      decoration: TextDecoration.lineThrough,
      decorationColor: Color(0xffA0A0A0),
      overflow: TextOverflow.ellipsis,
      fontWeight: FontWeight.w400,
    ),
    labelLarge: TextStyle(
      fontSize: 20.sp,
      color: Color(0xffFFFCFC),
      fontWeight: FontWeight.w500,
    ),

    labelMedium: TextStyle(color: Color(0xffC6C6C6), fontSize: 16.sp),
    labelSmall: TextStyle(
      fontSize: 14.sp,
      color: Color(0xffC6C6C6),
      fontWeight: FontWeight.w400,
    ),
  ),
  inputDecorationTheme: InputDecorationThemeData(
    hintStyle: TextStyle(color: Color(0xff6D6D6D)),
    filled: true,
    fillColor: Color(0XFF282828),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
  ),
  checkboxTheme: CheckboxThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(4),
    ),
    side: BorderSide(color: Color(0xFF6E6E6E), width: 2),
  ),
  listTileTheme: ListTileThemeData(
    titleTextStyle: TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.w400,
      color: Color(0xffFFFCFC),
    ),
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Color(0xFF181818),
    type: BottomNavigationBarType.fixed,
    selectedItemColor: Color(0xff15B86C),
    unselectedItemColor: Color(0xffC6C6C6),
  ),
  textButtonTheme: TextButtonThemeData(
    style: ButtonStyle(foregroundColor: WidgetStateProperty.all(Colors.white)),
  ),
  splashFactory: NoSplash.splashFactory,
  popupMenuTheme: PopupMenuThemeData(
    color: Color(0xFF181818),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    labelTextStyle: WidgetStateProperty.all(
      TextStyle(fontSize: 20.sp, color: Colors.white, fontWeight: FontWeight.w400),
    ),
  ),
);
