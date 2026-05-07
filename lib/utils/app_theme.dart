import 'package:evently/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:evently/utils/app_colors.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.whiteBgColor,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.whiteBgColor,
        selectedItemColor: AppColors.mainkColor,
        unselectedItemColor:AppColors.lightGreyColor,
      selectedLabelStyle: AppStyles.regular12MainColor,
      unselectedLabelStyle: AppStyles.regular12GreyColor,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.mainkColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30)
      )
    ),
    textTheme: TextTheme(
      headlineLarge: AppStyles.semi20Black,
      bodyLarge: AppStyles.semi20White,
      headlineMedium: AppStyles.regular14grey,
      headlineSmall: AppStyles.medium16Black,
      labelLarge: AppStyles.semi24MainColor,
      bodyMedium: AppStyles.semi16primary,
        bodySmall: AppStyles.medium14Black,
      titleLarge: AppStyles.regular14MainColor
    )
    //bottomSheetTheme: BottomSheetThemeData(

   // )
  );
 static final ThemeData darkTheme = ThemeData(
   scaffoldBackgroundColor: AppColors.DarkColor,
     bottomNavigationBarTheme: BottomNavigationBarThemeData(
         backgroundColor: AppColors.DarkColor,
       selectedItemColor: AppColors.mainkColor,
       unselectedItemColor:AppColors.greyColor,
       selectedLabelStyle: AppStyles.regular12MainColor,
       unselectedLabelStyle: AppStyles.regular12GreyColor,
     ),
     floatingActionButtonTheme: FloatingActionButtonThemeData(
       backgroundColor: AppColors.mainDarkColor,
         shape: RoundedRectangleBorder(
             borderRadius: BorderRadius.circular(30)
         )
     ),
     textTheme: TextTheme(
         headlineLarge: AppStyles.semi20White,
         headlineMedium: AppStyles.regular14White,
         headlineSmall: AppStyles.medium16White,
         bodyLarge: AppStyles.semi20White,
         labelLarge: AppStyles.semi24White,
         bodyMedium: AppStyles.semi16primary,
          bodySmall: AppStyles.medium14White,
         titleLarge: AppStyles.regular14MainDarkColor
     )

 );
}
