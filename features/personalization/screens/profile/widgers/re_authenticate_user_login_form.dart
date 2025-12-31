
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_store/features/personalization/controllers/user_controller.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/validators/validation.dart';

class ReAuthLoginForm extends StatelessWidget {
  const ReAuthLoginForm({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = UserController.instance;
    return Scaffold(

      appBar: AppBar(title: Text('Re-Authenticate User'),),

      body: SingleChildScrollView(

        child: Padding(

          padding: EdgeInsets.all(TSizes.defaultSpace),

          child: Form(

            key: controller.reAuthFormKey ,

            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,


                children: [
                  ///Email
                  TextFormField(
                    controller: controller.verifyEmail,

                    validator: (value) => TValidator.validateEmail(value),
                    decoration: const InputDecoration(prefixIcon: Icon(Iconsax.direct_right), labelText: TTexts.email),
                  ),
                  const SizedBox(height: TSizes.spaceBtwInputFields,),
                  ///Password
                  Obx(
                        () => TextFormField(
                      validator: (value) => TValidator.validatePassword(value),
                      controller: controller.verifyPassword,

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




                  const SizedBox(height: TSizes.spaceBtwSections,),

                  ///Sing In Button
                  SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => controller.reAuthenticateEmailAndPasswordUser(), child: const Text("Verify")),),

                ],
              ),
            ),
        ),
        ),


    );
  }
}
