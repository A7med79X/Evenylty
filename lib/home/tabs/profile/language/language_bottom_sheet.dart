import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/app_language_provider_.dart';
import 'package:evently/utils/app_colors.dart';
import 'package:evently/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LanguageBottomSheet extends StatelessWidget {
  const LanguageBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var languageProvider = Provider.of<AppLanguageProvider>(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.02,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () {
              languageProvider.ChangeLanguage("en");
              Navigator.pop(context);
            },
            child: languageProvider.appLanguage == 'en'
                ? getSelectedItemWidget(
                language: AppLocalizations.of(context)!.english)
                : getUnSelectedItemWidget(
                language: AppLocalizations.of(context)!.english),
          ),

          SizedBox(height: height * 0.015),

          InkWell(
            onTap: () {
              languageProvider.ChangeLanguage("ar");
              Navigator.pop(context);
            },
            child: languageProvider.appLanguage == 'ar'
                ? getSelectedItemWidget(
                language: AppLocalizations.of(context)!.arabic)
                : getUnSelectedItemWidget(
                language: AppLocalizations.of(context)!.arabic),
          ),
        ],
      ),
    );
  }

  Widget getSelectedItemWidget({required String language}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          language,
          style: AppStyles.semi20primary.copyWith(
            fontSize: 20,
          ),
        ),
        Icon(
          Icons.check,
          color: AppColors.DarkColor,
          size: 25,
        ),
      ],
    );
  }

  Widget getUnSelectedItemWidget({required String language}) {
    return Text(
      language,
      style: AppStyles.semi20Black.copyWith(
        fontSize: 20,
      ),
    );
  }
}