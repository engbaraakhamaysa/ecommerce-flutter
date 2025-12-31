import 'package:flutter/material.dart';
import '../../../../../../utils/constants/image_strings.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../../../../../../utils/constants/text_strings.dart';
import '../../../../../../utils/helpers/helper_functions.dart';
class TLoginHeader extends StatelessWidget {
  const TLoginHeader({
    super.key,

  });
  @override
  Widget build(BuildContext context) {

    ///Use THelperFunctions (isDarkMode) return a bool result true or false
    final dark = THelperFunctions.isDarkMode(context);
    ///Column b.c I need Three Children one to Image Tow to Title and three SubTitle
    return Column(
      children: [
        ///First Column have a Image in LoginScreen
        Image(
          height: 150,
          ///Get the image logo in assets and Check is a dark mode or light mode to be needs
          image: AssetImage( dark ? TImages.lightAppLogo : TImages.darkAppLogo),
        ),

        ///Second Column have a Title in LoginScreen
        Text(TTexts.loginTitle, style: Theme.of(context).textTheme.headlineMedium,),
        const SizedBox(height: TSizes.sm,),
        ///Third Column have a Sub-Title in LoginScreen
        Text(TTexts.loginSubtitle, style: Theme.of(context).textTheme.bodyMedium,),
      ],
    );
  }
}