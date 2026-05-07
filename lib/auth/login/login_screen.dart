import 'package:evently/auth/register/register_screen.dart';
import 'package:evently/firebase_utils.dart';
import 'package:evently/home/widget/custom_text_field.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/model/my_users.dart';
import 'package:evently/provider/app_theme_provider.dart';
import 'package:evently/provider/event_list.dart';
import 'package:evently/utils/app-roudes.dart';
import 'package:evently/utils/app_assets.dart';
import 'package:evently/utils/app_colors.dart';
import 'package:evently/utils/app_styles.dart';
import 'package:evently/utils/dialog_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

import '../../provider/user_provider.dart';






class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  var formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: themeProvider.isDarkMode()?AppColors.transparentColor : AppColors.whiteColor,
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios , color: themeProvider.isDarkMode()?AppColors.transparentColor : AppColors.whiteColor,)),
        centerTitle: true,
        title: Image.asset(AppAssets.Logo2),

      ),

      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: width*0.04,
          vertical: height*0.04
          ),
          child:
          Form(
            key:formkey ,
            child:
            Column(
              spacing: height*0.02,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(AppLocalizations.of(context)!.login_to_your_account,
                  style: Theme.of(context).textTheme.labelLarge,),
                CustomTextField(
                  filled: themeProvider.isDarkMode()? false : true,
                  fillColor: AppColors.whiteColor,
                  borderColor: themeProvider.isDarkMode() ? AppColors.mainkColor :
                  AppColors.strakWhiteColor,
                  prefixIcon: Icon(Icons.email_outlined ,
                    color: AppColors.lightGreyColor, size: 25,),
                  hintText: AppLocalizations.of(context)!.enter_your_email,
                  keyboardType: TextInputType.emailAddress,
                  hintStyle: AppStyles.regular14grey,
                  controller: emailController,
                  validator: (text){
                    if(text == null || text.trim().isEmpty){
                      return 'please enter email';
                    }
                    final bool emailValid =
                    RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                        .hasMatch(emailController.text);

                    if(!emailValid){
                      return 'please enter valid email ';
                    }
                    return null ;
                  },
                ),

                CustomTextField(
                  filled: themeProvider.isDarkMode()? false : true,
                  fillColor: AppColors.whiteColor,
                  borderColor: themeProvider.isDarkMode() ? AppColors.mainkColor :
                  AppColors.strakWhiteColor,
                  prefixIcon: Icon(Icons.lock,
                    color: AppColors.lightGreyColor, size: 25,),
                  hintText: AppLocalizations.of(context)!.enter_your_password,
                  hintStyle: AppStyles.regular14grey,
                  obscureText: true,
                  controller: passwordController,
                  validator: (text){
                    if(text == null || text.trim().isEmpty){
                      return 'please enter password';
                    }
                    if(text.length < 8 ){
                      return 'please should be at least 8 char';
                    }
                    return null ;
                  },
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    TextButton(onPressed: (){
                      Navigator.pushNamed(context, AppRoudes.forgetPassword);
                    },
                      child: Text(
                        AppLocalizations.of(context)!.forget_password,

                        style: AppStyles.semi16primary.copyWith(),
                        ),
                    )
                  ],
                ),
                ElevatedButton(onPressed: login,
                    child: Text(AppLocalizations.of(context)!.login,
                      style: TextStyle(color: AppColors.whiteColor),)
                      ,style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.strakDarkColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12)
                    )
                  ),),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RichText(
                      text: TextSpan(
                        text: AppLocalizations.of(context)!.dont_have_an_account,
                        style: TextStyle(
                          color: themeProvider.isDarkMode()?AppColors.pink : AppColors.greyColor,
                          fontWeight: FontWeight.bold,
                        ),
                        children: [
                          TextSpan(
                            text: AppLocalizations.of(context)!.sign_up,
                            style: TextStyle(
                              color:  themeProvider.isDarkMode()?
                              AppColors.mainDarkColor : AppColors.mainkColor,
                              decoration: TextDecoration.underline,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => RegisterScreen(),
                                  ),
                                );
                              },
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(AppLocalizations.of(context)!.or ,
                      style: TextStyle(
                        color: themeProvider.isDarkMode()?
                        AppColors.mainDarkColor : AppColors.mainkColor,
                      ),
                    ),
                  ],
                ),

            ElevatedButton(
              onPressed: () {
                print("object");
                signInWithGoogle();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: themeProvider.isDarkMode() ? AppColors.DarkColor : AppColors.whiteColor,
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.08,
                  vertical: 13,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(AppAssets.google),
                  SizedBox(width: width * 0.06),
                  Text(AppLocalizations.of(context)!.login_with_google,
                    style: TextStyle(
                        color: themeProvider.isDarkMode() ?
                        AppColors.mainDarkColor : AppColors.mainkColor,
                        fontSize: 20), ),
                ],
              ),
            ),
              ],
            ),
          ),
        ),
      ),
    );
  }







  void login()async{
    if(formkey.currentState?.validate()== true){


      DialogUtils.showLoding(
          context: context ,
          message: ('Loading....'),
      );
      try {
        final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text ,
        );


        var user = await FirebaseUtils.readUserFromFireStore(credential.user?.uid??'');

        if(user == null){
          return ;
        }

        var userProvider = Provider.of<UserProvider>(context , listen: false);
        userProvider.updateUser(user);

        var eventListProvider = Provider.of<EventList>(context , listen: false);

        eventListProvider.changeSelectedIndex(0, userProvider.currentUser!.id);


        DialogUtils.hideLoading(context: context);

        DialogUtils.showMessage(context: context,
            message: 'login Successfully' ,
            title: 'Success' , posActionName: 'OK' ,
            posAction: (){
              Navigator.of(context).pushNamed(AppRoudes.homeRouteName);
            }
        );

      } on FirebaseAuthException catch (e) {
        DialogUtils.hideLoading(context: context);
        DialogUtils.showMessage(context: context,
            message: 'Wrong password provided for that user.' ,
            title: 'Error' , posActionName: 'OK');
        if (e.code == 'user-not-found') {
          print('No user found for that email.');
        } else if (e.code == 'wrong-password') {
        }
      }
      catch(e){
        DialogUtils.hideLoading(context: context);
        DialogUtils.showMessage(context: context,
            message: e.toString(),
            title: 'Error' , posActionName: 'OK');
      }
    }
  }
  Future<void> signInWithGoogle() async {
    try {




      final GoogleSignIn signIn = GoogleSignIn.instance;
      signIn.initialize(serverClientId:
      '344960001150-1646s4qg757hm519rdlia3387rj1fkjr.apps.googleusercontent.com');

      final GoogleSignInAccount? googleUser = await GoogleSignIn.instance
          .authenticate();
      if (googleUser == null) {
        return;
      };

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;


      final credential = GoogleAuthProvider.credential(
          idToken: googleAuth.idToken);


      final userCredential = await FirebaseAuth.instance.signInWithCredential(
          credential);

      final firebaseUser = userCredential.user;

      if (firebaseUser != null) {
        MyUsers user = MyUsers(id: firebaseUser.uid,
            name: firebaseUser.displayName ?? '',
            email: firebaseUser.email ?? ''
        );

        FirebaseUtils.addUserToFireStore(user);

        final userProvider = Provider.of<UserProvider>(context, listen: false);
        userProvider.updateUser(user);

        final eventListProvider = Provider.of<EventList>(
            context, listen: false);
        eventListProvider.changIndex(0, firebaseUser.uid);

        DialogUtils.showMessage(
            context: context,
            message: 'Google Sign Successfully',
            posAction: () {
              Navigator.pushReplacementNamed(context, AppRoudes.homeRouteName);
            }, posActionName: 'Ok'
        );
      }
    }catch(e){
      DialogUtils.showMessage(
          context: context,
          message: 'sign in failed . please try again',
          posActionName: 'Ok'
      );
    }
  }
  }
