


import 'package:evently/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


import '../../provider/app_language_provider_.dart';
import '../../provider/app_theme_provider.dart';
import '../../provider/event_list.dart';
import '../../utils/app_assets.dart';
import '../../utils/app_colors.dart';


class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});



  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var eventListProvider =Provider.of<EventList>(context);



    var themeProvider = Provider.of<AppThemeProvider>(context);
    Provider.of<AppLanguageProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        title: Text("Forget Password", style: AppStyles.semi16primary,),
        centerTitle: true,
      ),

      body:Padding(
        padding: EdgeInsets.symmetric(horizontal: 60 , vertical: 40),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(AppAssets.forget),
              Padding(
                padding:  EdgeInsets.symmetric(vertical: 50),
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.strakDarkColor,
                    minimumSize: Size(
                      double.infinity,
                      60,),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child:  Text(
                    "Reset Password",
                    style: TextStyle(
                      color: AppColors.whiteColor,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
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
}
