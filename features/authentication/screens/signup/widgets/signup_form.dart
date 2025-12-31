
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_store/features/authentication/screens/signup/widgets/terms_conditions.dart';
import 'package:my_store/utils/validators/validation.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../controllers/singup/signup_controller.dart';


class TSingupForm extends StatelessWidget {
  const TSingupForm({
    super.key,

  });



  @override
  Widget build(BuildContext context) {

    final controller = Get.put(SingupController());

    return Form(
      key: controller.signupFormKey,

        child: Column(

      children: [
        Row(
          children: [
            ///First Name
            Expanded(
              child: TextFormField(
                /// Take Input
                controller: controller.firstName,
                /// Validator Name is Empty or null
                validator: (value) => TValidator.validateEmptyText('First name', value),
                expands: false,
                decoration: const InputDecoration(labelText: TTexts.firstName,prefixIcon: Icon(Iconsax.user)),
              ),
            ),

            const SizedBox(width: TSizes.spaceBtwInputFields,),
            ///Last Name
            Expanded(
              child: TextFormField(
                /// Take Input
                controller: controller.lastName,
                /// Validator Name is Empty or null
                validator: (value) => TValidator.validateEmptyText('Lest name', value),
                expands: false,
                decoration: const InputDecoration(labelText: TTexts.lastName,prefixIcon: Icon(Iconsax.user)),
              ),
            ),



          ],
        ),

        const SizedBox(height: TSizes.spaceBtwInputFields,),
        ///User Name
        TextFormField(
          controller: controller.username,
          validator: (value) => TValidator.validateEmptyText('Username', value),
          expands: false,
          decoration: const InputDecoration(labelText: TTexts.username, prefixIcon: Icon (Iconsax.user_edit)),
        ),

        const SizedBox(height: TSizes.spaceBtwInputFields,),
        ///Email
        TextFormField(
          validator: (value) => TValidator.validateEmail(value),
          controller: controller.email,
          expands: false,
          decoration: const InputDecoration(labelText: TTexts.email, prefixIcon: Icon (Iconsax.direct)),
        ),
        const SizedBox(height: TSizes.spaceBtwInputFields,),

        ///Phone Number
        TextFormField(
          controller: controller.phoneNumber,
          validator: (value) => TValidator.validatePhoneNumber(value),
          expands: false,
          decoration: const InputDecoration(labelText: TTexts.phoneNumber, prefixIcon: Icon (Iconsax.call)),
        ),
        const SizedBox(height: TSizes.spaceBtwInputFields,),

        ///Password
        /// Obx to Set State a HidePassword or Show Password
        Obx(
          () => TextFormField(
            validator: (value) => TValidator.validatePassword(value),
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
        const SizedBox(height: TSizes.spaceBtwInputFields,),

        ///Terms&Conditions Checkbox
        const TTermsAndConditionCheckbox(),

        const SizedBox(height: TSizes.spaceBtwSections,),


        ///Sign up Button
        SizedBox(width: double.infinity,child: ElevatedButton(onPressed: () => controller.singup() , child: const Text(TTexts.createAccount)),)


      ],
    )
    );
  }
}

