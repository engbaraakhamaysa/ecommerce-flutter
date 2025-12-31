import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_store/features/authentication/screens/login/widgets/login_form.dart';
import 'package:my_store/features/authentication/screens/login/widgets/login_header.dart';
import '../../../../../common/styles/spacing_styles.dart';
import '../../../../../common/widgets/login_signup/form_divider.dart';
import '../../../../../common/widgets/login_signup/social_buttons.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return  Scaffold(
      //SingleChildScrollView : user this widget  to Scroll the Screen to down and up use to help small screens dives
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyle.paddingWithAppBarHeight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // TLogin Header have a Loge, Titel and Sub-Title
            const TLoginHeader(),


            ///TextFormFiled in LoginScreen
            const TLoginForm(),


            ///Divider
            TFormDivider(dividerText: TTexts.orSignInWith.capitalize!),

            const SizedBox(height: TSizes.spaceBtwSections,),


            /// Footer have a to Social Buttons a google and facebook
            const TSocialButtons()

          ],

          ),




        ),
      )


    );
  }
}








