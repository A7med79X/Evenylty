import 'package:evently/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../provider/app_theme_provider.dart';
import '../../utils/app-roudes.dart';
import '../../utils/app_colors.dart';
import '../tabs/profile/language/language_bottom_sheet.dart';

class Start extends StatefulWidget {
  const Start({super.key});

  @override
  State<Start> createState() => _StartState();
}

class _StartState extends State<Start> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context);

    isDark = themeProvider.isDarkMode();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: themeProvider.isDarkMode()?AppColors.transparentColor : AppColors.whiteColor,
        title: Image.asset(AppAssets.Logo2),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 30,
          ),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Image.asset(AppAssets.onboarding1),

               SizedBox(height: 20),

              Text(
                AppLocalizations.of(context)!.personalize_your_experience,
                style: TextStyle(
                  color: themeProvider.isDarkMode() ? AppColors.whiteColor : AppColors.blackColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 15),

              Text(
                AppLocalizations.of(context)!.choose_your_preferred_theme_and_language_to_get_started_with_a_comfortable_tailored_experience_that_suits_your_style,
                style: TextStyle(
                  color:  themeProvider.isDarkMode() ? AppColors.pink : AppColors.greyColor,
                  fontSize: 18,
                ),
              ),

               SizedBox(height: 20),
              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppLocalizations.of(context)!
                        .language,
                    style: TextStyle(
                      fontSize: 22,
                      color:
                      themeProvider.isDarkMode()
                          ? AppColors.whiteColor
                          : AppColors.mainDarkColor,
                    ),
                  ),
                  Container(
                    padding:  EdgeInsets.symmetric(horizontal: 20, vertical: 3),
                    decoration: BoxDecoration(
                      color:themeProvider.isDarkMode()
                          ? AppColors.mainDarkColor
                          : AppColors.mainkColor ,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: themeProvider.isDarkMode()
                          ? AppColors.mainDarkColor
                          : AppColors.whiteColor,
                        width: 2,
                      ),
                    ),
                    child: TextButton(
                      onPressed: () {
                        showLanguageBottomSheet();
                      },
                      child: Text(
                        Localizations.localeOf(context).languageCode == 'ar'
                            ? 'AR'
                            : 'EN',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: themeProvider.isDarkMode()
                            ? AppColors.whiteColor
                            : AppColors.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppLocalizations.of(context)!.theme,
                    style: TextStyle(
                      fontSize: 23,
                      color: themeProvider.isDarkMode()
                          ? AppColors.whiteColor
                          : AppColors.mainDarkColor,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        padding:  EdgeInsets.symmetric(horizontal: 25, vertical: 3),
                        margin: EdgeInsets.symmetric(horizontal: 1),
                        decoration: BoxDecoration(
                          color: themeProvider.isDarkMode()
                            ? AppColors.mainDarkColor
                            : AppColors.mainkColor,
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          border: Border.all(
                            color: themeProvider.isDarkMode()
                                ? AppColors.mainDarkColor
                                : AppColors.whiteColor,
                          ),
                        ),
                        child: IconButton(
                          onPressed: () {
                            final newValue = !themeProvider.isDarkMode();

                            themeProvider.changeTheme(
                              newValue ? ThemeMode.dark : ThemeMode.light,
                            );

                            setState(() {});
                          },
                          icon: Icon(
                            themeProvider.isDarkMode()
                                ? Icons.light_mode_outlined
                                : Icons.dark_mode,
                            color: themeProvider.isDarkMode()
                                ? AppColors.whiteColor
                                : AppColors.whiteColor,
                            size: 35,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 15),

              SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      AppRoudes
                          .onboardingScreen,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                    themeProvider.isDarkMode() ? AppColors.mainDarkColor : AppColors.mainkColor,
                    minimumSize:
                     Size(
                      double.infinity,
                      60,
                    ),
                    side: BorderSide(
                      color: themeProvider.isDarkMode()
                          ? AppColors.mainDarkColor
                          : AppColors.mainkColor,
                      width: 2,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(
                    AppLocalizations.of(context)!.lets_start,
                    style: TextStyle(
                      color:
                      AppColors.whiteColor,
                      fontSize: 26,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  void showLanguageBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) =>
      const LanguageBottomSheet(),
    );
  }
}