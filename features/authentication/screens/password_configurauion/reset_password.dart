import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_store/features/authentication/controllers/forget_password/forget_password_controller.dart';
import 'package:my_store/features/authentication/screens/login/login.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/helper_functions.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key, required this.email});

  final String email;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: () => Get.back(), icon: const Icon(CupertinoIcons.clear)),
        ],
      ),
      body:  SingleChildScrollView(
        child: Padding(
          padding:  const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [


              /// Image with 60% of screen width
              Image(image: const  AssetImage(TImages.deliveredEmailIllustration) , width: THelperFunctions.screenWidth() * 0.6,),
              const SizedBox(height: TSizes.spaceBtwSections,),


              Text(email, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center,),
              const SizedBox(height: TSizes.spaceBtwItems,),
              Text(TTexts.changeYourPasswordSubTitle,style: Theme.of(context).textTheme.labelLarge, textAlign: TextAlign.center,),
              const SizedBox(height: TSizes.spaceBtwItems,),


              SizedBox(width: double.infinity,

                child: ElevatedButton(

                    onPressed: () => Get.offAll(() => const LoginScreen()),

                    child: const Text(TTexts.done))

              ),

              const SizedBox(height: TSizes.spaceBtwItems,),

              SizedBox(width: double.infinity,

                child: TextButton(

                    onPressed: () => ForgetPasswordController.instance.resendPasswordRestEmail(email),

                    child: const Text(TTexts.resendEmail)) ,),


            ],
          ),
        ),
      ),
    );
  }
}
