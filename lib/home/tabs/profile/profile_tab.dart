import 'package:evently/home/tabs/profile/language/language_bottom_sheet.dart';
import 'package:evently/home/tabs/profile/theme/theme_bottom_sheet.dart';
import 'package:evently/home/tabs/profile/widget/setting_item.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/app_theme_provider.dart';
import 'package:evently/utils/app-roudes.dart';
import 'package:evently/utils/app_assets.dart';
import 'package:evently/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../provider/user_provider.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  bool isDark = false ;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var userProvider = Provider.of<UserProvider>(context);
    
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: width*0.04, vertical: height*0.04),
        child: Column(
          spacing: height*0.04,
          children: [
            Image.asset(AppAssets.Logo),
            Text(userProvider.currentUser!.name ,
                style: Theme.of(context).textTheme.headlineLarge),
            Text(userProvider.currentUser!.email ,
                style: Theme.of(context).textTheme.headlineMedium),
            SettingItem(
                text: AppLocalizations.of(context)!.dark_mode,
                item: Switch(
                    value: isDark,
                    onChanged: (newValue){
                      isDark = newValue ;
                      //todo : change theme in provider
                     themeProvider.changeTheme(
                       isDark? ThemeMode.dark : ThemeMode.light
                     );
                      setState(() {

                      });
                    },
                )),
            SettingItem(text: AppLocalizations.of(context)!.language
                , item: IconButton(
                  icon: Icon(Icons.arrow_forward_ios_outlined),
                  onPressed: (){
                    //todo : show language bottom sheet
                    showLanguageBottomSheet();
                  },
                  color:themeProvider.isDarkMode()?AppColors.mainDarkColor:
                      AppColors.mainkColor
                )
            ),
            SettingItem(text: AppLocalizations.of(context)!.logout
                , item: IconButton(onPressed: (){
                  //todo : logout
                Navigator.of(context).pushNamedAndRemoveUntil(
                    AppRoudes.loginRouteName,
                    (route) => false,
                );
                },
                    icon: Icon(Icons.logout , size: 30, color: AppColors.redColor,
                    )),
                
            ),
          ],
        ),
      ),
    );
  }

  void showLanguageBottomSheet(){
    showModalBottomSheet(context: context,
        builder: (context) => LanguageBottomSheet(),
    );
  }
  void showThemeBottomSheet(){
    showModalBottomSheet(context: context,
        builder: (context) => ThemeBottomSheet() ,
    );
  }
}
