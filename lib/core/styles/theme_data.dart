import 'package:clean_architecture/core/styles/app_colors.dart';
import 'package:clean_architecture/core/styles/app_fonts.dart';
import 'package:clean_architecture/core/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    // pageTransitionsTheme: PageTransitionsTheme(
    //   builders: {
    //     TargetPlatform.android:
    //         GoTransitions.slide.toRight.withFade,
    //     TargetPlatform.iOS: GoTransitions.cupertino,
    //     TargetPlatform.macOS: GoTransitions.cupertino,
    //   },
    // ),
    fontFamily: AppFonts.primaryFont,
    scaffoldBackgroundColor: AppColors.whiteColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primaryColor,
      brightness: Brightness.light,
    ),
    textTheme: TextTheme(titleLarge: AppTextStyles.headingTextStyle),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: AppColors.whiteColor,
      surfaceTintColor: Colors.transparent,
      iconTheme: IconThemeData(size: 19.sp, color: AppColors.primaryColor),
      actionsIconTheme: IconThemeData(
        color: AppColors.primaryColor,
        size: 19.sp,
      ),
    ),
    buttonTheme: ButtonThemeData(buttonColor: AppColors.primaryColor),
    inputDecorationTheme: InputDecorationTheme(
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: Color(0xffE6E6E6), width: 1.w),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: Color(0xffE6E6E6), width: 1.w),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: AppColors.redColor, width: 1.w),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: AppColors.redColor, width: 1.w),
      ),
      filled: true,
      fillColor: AppColors.whiteColor,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: AppFonts.primaryFont,
    scaffoldBackgroundColor: AppColors.blackColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primaryColor,
      brightness: Brightness.dark,
    ),
  );
}
