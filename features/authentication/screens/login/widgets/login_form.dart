import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_store/features/authentication/controllers/login/login_controller.dart';
import 'package:my_store/features/authentication/screens/signup/signup.dart';
import 'package:my_store/utils/validators/validation.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../../../../../../utils/constants/text_strings.dart';
import '../../password_configurauion/forget_password.dart';

class TLoginForm extends StatelessWidget {
  const TLoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(LoginController());

    return Form(


      ///Use Key to checked is Form is correct insert information or not
      key: controller.loginFormKey ,

      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: TSizes.spaceBtwSections),
        child: Column(
          children: [

            ///Email
            TextFormField(
              ///controller use to take the input in TextFormField
              controller: controller.email,

              ///validator checked if the email is entered correctly
              validator: (value) => TValidator.validateEmail(value),
              /// decoration It contains to Icon TextFormFiled and label Text
              decoration: const InputDecoration(prefixIcon: Icon(Iconsax.direct_right), labelText: TTexts.email),
            ),

            const SizedBox(height: TSizes.spaceBtwInputFields,),

            ///Password
            ///Use Obx b.c I need setState() for Hide Password or Show Password
            Obx(() => TextFormField(

              ///Validate a Password is Conforms to the Rules
                validator: (value) => TValidator.validatePassword(value),
              ///controller use to take the input in TextFormField
                controller: controller.password,

                obscureText: controller.hidePassword.value,

                expands: false,
                decoration:  InputDecoration(
                    labelText: TTexts.password,
                    prefixIcon: const Icon (Iconsax.password_check),
                    suffixIcon: IconButton(
                        onPressed: () => controller.hidePassword.value = !controller.hidePassword.value,
                        icon:   Icon(controller.hidePassword.value? Iconsax.eye_slash : Iconsax.eye)
                    )
                ),
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwInputFields / 2,),


            ///Remember Me & ForgerPassword
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ///Remember Me
                Row(
                  children: [
                    Obx(() => Checkbox(
                      value: controller.rememberMe.value,
                      onChanged: (value) => controller.rememberMe.value = !controller.rememberMe.value,
                    )
                    ),
                    const Text(TTexts.rememberMe),
                  ],
                ),

                /// Forger Password
                TextButton(onPressed: () => Get.to(() => const ForgetPassword()) , child: const Text(TTexts.forgotPassword))

              ],
            ),


            const SizedBox(height: TSizes.spaceBtwSections,),

            ///Sing In Button
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => controller.emailAndPasswordSingIn(), child: const Text(TTexts.signIn)),),
            const SizedBox(height: TSizes.spaceBtwItems,),
            ///Create Account Button
            SizedBox(width: double.infinity, child: OutlinedButton(onPressed: () => Get.to(() => const SignupScreen()), child: const Text(TTexts.createAccount)),),

          ],
        ),
      ),
    );
  }
}