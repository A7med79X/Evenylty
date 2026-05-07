import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/app_theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemeBottomSheet extends StatefulWidget {
  const ThemeBottomSheet({super.key});

  @override
  State<ThemeBottomSheet> createState() => _ThemeBottomSheetState();
}

class _ThemeBottomSheetState extends State<ThemeBottomSheet> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal:
      width*0.04,
          vertical:
          height*0.04),
      child:
      Column(
        spacing: height*0.04,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: (){
              //todo : change theme to dark
              themeProvider.changeTheme(ThemeMode.dark);
            },
            child: themeProvider.appTheme == ThemeMode.dark?
                getSelectedItemWidget(theme: AppLocalizations.of(context)!.dark):
                getUnSelectedItemWidget(theme: AppLocalizations.of(context)!.dark),
          ),
          InkWell(
            onTap: (){
              //todo : change theme to light
              themeProvider.changeTheme(ThemeMode.light);
            },
              child: themeProvider.appTheme == ThemeMode.light ?
              getSelectedItemWidget(theme: AppLocalizations.of(context)!.light):
              getUnSelectedItemWidget(theme: AppLocalizations.of(context)!.light))
        ],
      ),
    );
  }

  Widget getSelectedItemWidget({required String theme}){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(theme),
        Icon(Icons.check)
      ],
    );
  }
  Widget getUnSelectedItemWidget({required String theme}){
    return Text(theme);
  }
}
