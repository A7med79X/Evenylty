import 'package:evently/provider/app_theme_provider.dart';
import 'package:evently/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingItem extends StatelessWidget {
  String text ;
  Widget item ;
   SettingItem({super.key , required this.text , required this.item});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var themeProvider = Provider.of<AppThemeProvider>(context);


    return Container(
      padding: EdgeInsets.symmetric(horizontal: width*0.02 , vertical: height*0.01),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: themeProvider.isDarkMode()? AppColors.transparentColor
        : AppColors.strakWhiteColor,
        border: Border.all(
          color: themeProvider.isDarkMode()? AppColors.strakDarkColor :
          AppColors.lightGreyColor,
          width: 1,
        )
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text , style: Theme.of(context).textTheme.headlineSmall),
          item
        ],
      ),
    );
  }
}
