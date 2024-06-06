import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';

class AcnooTheme {
  static final lightTheme = ThemeData(
    //Typography
    fontFamily: 'Poppins',
    colorScheme:
        ThemeData().colorScheme.copyWith(primary: AcnooAppColors.kPrimary),
    useMaterial3: false,
    //Appereance
    scaffoldBackgroundColor: AcnooAppColors.kPrimary,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      titleSpacing: 0,
      titleTextStyle: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 20.sp,
        fontWeight: FontWeight.w500,
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AcnooAppColors.kPrimary,
        foregroundColor: AcnooAppColors.kWhite),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        textStyle: MaterialStateProperty.all(
          TextStyle(fontFamily: 'Poppins', fontSize: 20),
        ),
        overlayColor: MaterialStateProperty.all(
          AcnooAppColors.kPrimary.withOpacity(0.1),
        ),
      ),
    ),
    //Icon Data
    iconTheme: IconThemeData(size: 24.sp),
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        iconSize: MaterialStateProperty.all(24.sp),
      ),
    ),
    //Text field theme
    inputDecorationTheme: InputDecorationTheme(
        contentPadding: REdgeInsets.fromLTRB(12, 14, 12, 14),
        hintStyle: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 16.sp),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        floatingLabelStyle:
            AcnooTextStyle.kSubtitleText.copyWith(fontSize: 18.spMax),
        isDense: true,
        labelStyle: AcnooTextStyle.kSubtitleText.copyWith(
          color: AcnooAppColors.k02.withOpacity(0.65),
          fontSize: 18.spMax,
        ),
        //Enabled Border
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(5.0),
          ),
          borderSide: BorderSide(
            width: 1.w,
            color: Color(0xffD7D9DE),
          ),
        ),

        //Focus Border
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(5.0),
          ),

          //Previous Color [color: AcnooAppColors.k02,]
          borderSide: BorderSide(color: AcnooAppColors.kPrimary, width: 1.5.w),
        ),

        //Error Border
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(5.0),
          ),
          borderSide: BorderSide(color: AcnooAppColors.k06, width: 1.w),
        ),

        //Error Focus Border
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(5.0),
          ),
          borderSide: BorderSide(color: AcnooAppColors.k06, width: 1.w),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(5.0),
          ),
          borderSide: BorderSide(
            width: 1.w,
            color: AcnooAppColors.kLine,
          ),
        ),
        //Suffix Icon Color
        suffixIconColor: AcnooAppColors.k03),
    //Checkbox theme
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
      checkColor: MaterialStateProperty.all(AcnooAppColors.kWhite),
      side: BorderSide(
        width: 1,
        color: AcnooAppColors.kPrimary,
      ),
    ),
    //Bottom Navigation theme
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AcnooAppColors.kPrimary,
      unselectedItemColor: AcnooAppColors.k03,
      selectedLabelStyle:
          AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12.sp),
      unselectedLabelStyle:
          AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12.sp),
    ),
  );

  static final darkTheme = ThemeData(
    //Typography
    fontFamily: 'Poppins',
    colorScheme:
        ThemeData().colorScheme.copyWith(primary: AcnooAppColors.kPrimary),
    useMaterial3: false,
    //Appereance
    scaffoldBackgroundColor: AcnooAppColors.kDarkbg,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      titleSpacing: 0,
      titleTextStyle: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 20.sp,
        fontWeight: FontWeight.w500,
      ),
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AcnooAppColors.kPrimary,
        foregroundColor: AcnooAppColors.kWhite),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        textStyle: MaterialStateProperty.all(
          TextStyle(fontFamily: 'Poppins', fontSize: 20),
        ),
        overlayColor: MaterialStateProperty.all(
          AcnooAppColors.kPrimary.withOpacity(0.1),
        ),
      ),
    ),

    //Icon Data
    iconTheme: IconThemeData(size: 24.sp),
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        iconSize: MaterialStateProperty.all(24.sp),
      ),
    ),

    //Text field theme
    inputDecorationTheme: InputDecorationTheme(
        contentPadding: REdgeInsets.fromLTRB(12, 14, 12, 14),
        hintStyle: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 16.sp),
        // floatingLabelBehavior: FloatingLabelBehavior.always,
        floatingLabelStyle:
            AcnooTextStyle.kSubtitleText.copyWith(fontSize: 18.spMax),
        isDense: true,
        labelStyle: AcnooTextStyle.kSubtitleText
            .copyWith(color: AcnooAppColors.k02, fontSize: 16.spMax),

        //Enabled Border
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(5.0),
          ),
          borderSide: BorderSide(
            width: 1.w,
            color: Color(0xffD7D9DE),
          ),
        ),

        //Focus Border
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(5.0),
          ),

          //Previous Color [color: AcnooAppColors.k02,]
          borderSide: BorderSide(color: AcnooAppColors.kPrimary, width: 1.5.w),
        ),

        //Error Border
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(5.0),
          ),
          borderSide: BorderSide(color: AcnooAppColors.k06, width: 1.w),
        ),

        //Error Focus Border
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(5.0),
          ),
          borderSide: BorderSide(color: AcnooAppColors.k06, width: 1.w),
        ),

        //Suffix Icon Color
        suffixIconColor: AcnooAppColors.k03),

    //Checkbox theme
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
      checkColor: MaterialStateProperty.all(AcnooAppColors.kWhite),
      side: BorderSide(
        width: 1,
        color: AcnooAppColors.kPrimary,
      ),
    ),
    //Bottom Navigation theme
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AcnooAppColors.kPrimary,
      unselectedItemColor: AcnooAppColors.k03,
      selectedLabelStyle:
          AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12.sp),
      unselectedLabelStyle:
          AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12.sp),
    ),
  );
}
