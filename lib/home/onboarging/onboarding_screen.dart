import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/utils/app-roudes.dart';
import 'package:evently/utils/app_assets.dart';
import 'package:evently/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:provider/provider.dart';

import '../../provider/app_theme_provider.dart';
import '../../utils/app_colors.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context);


    return Scaffold(
      appBar: AppBar(
        backgroundColor: themeProvider.isDarkMode()?AppColors.transparentColor : AppColors.whiteColor,
        title: Image.asset(AppAssets.Logo2),
        centerTitle: true,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)),
        actions: [
          TextButton(onPressed: (){
            Navigator.pushNamed(context, AppRoudes.loginRouteName);
          }, child: Text(AppLocalizations.of(context)!.skip , style: AppStyles.semi16primary,))],
      ),
      body: IntroductionScreen(
        showDoneButton: true,
        showNextButton: true,
        showBackButton: true,
        back: Text(AppLocalizations.of(context)!.back , style: AppStyles.semi16primary,),
        next: Text(AppLocalizations.of(context)!.next , style: AppStyles.semi16primary,),
        done: Text(AppLocalizations.of(context)!.done , style: AppStyles.semi16primary,),
        onDone: (){
          Navigator.pushNamed(context, AppRoudes.loginRouteName);
        },
        pages: [



          PageViewModel(
            decoration: PageDecoration(
              pageColor:themeProvider.isDarkMode()?AppColors.transparentColor : AppColors.whiteColor,
              bodyTextStyle: AppStyles.medium16gray,
              titleTextStyle: AppStyles.semi20Black,
            ),
            title: AppLocalizations.of(context)!.find_events_that_inspire_you,
            body: AppLocalizations.of(context)!.dive_into_a_world_of_events_crafted_to_fit_your_unique_interests_whether_your_into_live_music_art_workshops_professional_networking_or_simply_discovering_new_experiences_we_have_something_for_everyone_our_curated_recommendations_will_help_you_explore_connect_and_make_the_most_of_every_opportunity_around_you,
            image: Image.asset(AppAssets.onboarding),
          ),


          PageViewModel(
            decoration: PageDecoration(
              pageColor: themeProvider.isDarkMode()?AppColors.transparentColor : AppColors.whiteColor,
              bodyTextStyle: AppStyles.medium16gray,
              titleTextStyle: AppStyles.semi20Black,
            ),
            title: AppLocalizations.of(context)!.effortless_event_planning,
            body: AppLocalizations.of(context)!.take_the_hassle_out_of_organizing_events_with_our_all_in_one_planning_tools_From_setting_up_invites_and_managing_rsvps_to_scheduling_reminders_and_coordinating_details_weve_got_yo_covered_plan_with_ease_and_focus_on_what_matters_creating_an_unforgettable_experience_for_you_and_your_guests,
            image: Image.asset(AppAssets.onboarding),
          ),


          PageViewModel(
            decoration: PageDecoration(

              pageColor:
              themeProvider.isDarkMode()?AppColors.transparentColor : AppColors.whiteColor,

              bodyTextStyle: AppStyles.medium16gray,


              titleTextStyle: AppStyles.semi20Black,
            ),
            title: AppLocalizations.of(context)!.connect_with_friends_share_moments,
            body: AppLocalizations.of(context)!.make_every_event_memorable_by_sharing_the_experience_with_others_our_platform_lets_you_invite_friends_keep_everyone_in_the_loop_and_celebrate_moments_together_capture_and_share_the_excitement_with_your_network_so_you_can_relive_the_highlights_and_cherish_the_memories,
            image: Image.asset(AppAssets.onboarding1),
          ),
        ],



        globalBackgroundColor: themeProvider.isDarkMode()?AppColors.transparentColor : AppColors.whiteColor,
        dotsDecorator: DotsDecorator(
          activeSize: Size(20, 10),
          size: Size.square(10),
          activeColor: themeProvider.isDarkMode()?AppColors.mainDarkColor : AppColors.mainkColor,
          color:  themeProvider.isDarkMode()?AppColors.whiteColor : AppColors.mainkColor,
          spacing: EdgeInsets.symmetric(horizontal: 5),
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
      ),
    );
  }
}
