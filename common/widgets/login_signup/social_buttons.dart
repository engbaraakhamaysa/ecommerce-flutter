import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_store/features/authentication/controllers/login/login_controller.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/sizes.dart';

class TSocialButtons extends StatelessWidget {
  const TSocialButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(LoginController());
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,

      children: [
        ///First Children in the Row is a google Image
        Container(
          decoration: BoxDecoration(border: Border.all(color:TColors.grey),borderRadius: BorderRadius.circular(100)),
          ///IconButton to I need insert a logo to google is a button
          child: IconButton(
            onPressed: () => controller.googleSignIn(),
            ///icon : Controller to width and height sizes image
            icon: const Image(
              width: TSizes.iconMd,
              height: TSizes.iconMd,
              image: AssetImage(TImages.google),
            ),
          ),
        ),
        const SizedBox(width: TSizes.spaceBtwItems,),

        ///Sound Children in the Row is a google Image
        Container(

          decoration: BoxDecoration(border: Border.all(color:TColors.grey),borderRadius: BorderRadius.circular(100)),
          child: IconButton(
            onPressed: (){},
            icon: const Image(
              width: TSizes.iconMd,
              height: TSizes.iconMd,
              image: AssetImage(TImages.facebook),
            ),
          ),
        ),

      ],
    );
  }
}