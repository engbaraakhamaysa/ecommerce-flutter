import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_store/data/repositories/authentication/authentication_repository.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '../../controllers/singup/verify_email_controller.dart';



class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key, this.email});


  ///Get email in singup_controller
  final String? email;

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(VerifyEmailController());
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        ///use Action to close a page VerifyEmail
        actions: [
          IconButton(onPressed: () => AuthenticationRepository.instance.logout(), icon: const Icon(CupertinoIcons.clear))
        ],
      ),

      /// Use SingleChildScrollView to Scroll to up & down Form
      body:  SingleChildScrollView(
        //Padding to

        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              ///First Children have a Image. Edit width How a screen Dives is Width
              Image(image: const AssetImage(TImages.deliveredEmailIllustration) , width: THelperFunctions.screenWidth() * 0.6,),


              const SizedBox(height: TSizes.spaceBtwSections,),




              ///Simple Text and text is center screen
              Text(TTexts.confirmEmail, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center,),


              const SizedBox(height: TSizes.spaceBtwItems,),

              ///Get email in singup_controller if null view a ' '
              Text(email ?? '',style: Theme.of(context).textTheme.labelLarge, textAlign: TextAlign.center,),

              const SizedBox(height: TSizes.spaceBtwItems,),

              ///Simple Text and text is center screen
              Text(TTexts.confirmEmailSubTitle,style: Theme.of(context).textTheme.labelMedium, textAlign: TextAlign.center,),

              const SizedBox(height: TSizes.spaceBtwItems,),

              /// Continue Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                    onPressed: () => controller.checkEmailVerificationStatus(),
                    child: const Text(TTexts.tContinue)),
              ),
              const SizedBox(
                height: TSizes.spaceBtwItems,
              ),

              ///Resend Email
              SizedBox(
                width: double.infinity,
                child: TextButton(
                    onPressed: () => controller.sendEmailVerification(),
                    child: const Text(TTexts.resendEmail)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


