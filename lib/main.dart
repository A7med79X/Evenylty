import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/auth/forgetpassword/forget_password.dart';
import 'package:evently/auth/login/login_screen.dart';
import 'package:evently/auth/register/register_screen.dart';
import 'package:evently/firebase_options.dart';
import 'package:evently/home/add_event/add_event.dart';
import 'package:evently/home/add_event/details_screen.dart';
import 'package:evently/home/home_screen.dart';
import 'package:evently/home/onboarging/onboarding_screen.dart';
import 'package:evently/home/onboarting_start/start.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/app_language_provider_.dart';
import 'package:evently/provider/app_theme_provider.dart';
import 'package:evently/provider/event_list.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/utils/app-roudes.dart';
import 'package:evently/utils/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // await FirebaseFirestore.instance.disableNetwork();
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) =>  AppLanguageProvider(),),
      ChangeNotifierProvider(create: (context) =>  AppThemeProvider(),),
      ChangeNotifierProvider(create: (context) =>  EventList(),),
      ChangeNotifierProvider(create: (context) =>  UserProvider(),),
    ],
      child: const MyApp()));
}
class MyApp extends StatelessWidget{
  const MyApp ({super.key});
  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoudes.onboardingStart,
      routes:{
        AppRoudes.homeRouteName : (context) => HomeScreen(),
        AppRoudes.loginRouteName : (context) => LoginScreen(),
        AppRoudes.registerRouteName : (context) => RegisterScreen(),
        AppRoudes.addEventRouteName : (context) => AddEvent(),
        AppRoudes.onboardingScreen: (context) => OnboardingScreen(),
        AppRoudes.forgetPassword: (context) => ForgetPassword(),
        AppRoudes.onboardingStart: (context) => Start(),
        AppRoudes.detailsScreen: (context) => DetilesScreen(),
      },
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(languageProvider.appLanguage),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.appTheme,
    );
  }
}