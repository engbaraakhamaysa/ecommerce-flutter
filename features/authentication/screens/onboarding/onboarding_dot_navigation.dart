import 'package:flutter/material.dart';
import 'package:my_store/features/authentication/controllers/onboarding/onbording_controller.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../../../../../../utils/device/device_utility.dart';
import '../../../../../../utils/helpers/helper_functions.dart';

class OnBoardingDotNavigation extends StatelessWidget {
  const OnBoardingDotNavigation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingController.instance;
    //Use The HelperFunctions How The mode use isDarkMode return a bool result false or true
    final dark = THelperFunctions.isDarkMode(context);

    // Positioned to left down Screen use TDeviceUtils Know how Height
    // and Sizes of Distance form left side
    return Positioned(

      bottom: TDeviceUtils.getBottomNavigationBarHeight(),
      left: TSizes.defaultSpace,

      //Use A Package: smooth_page_indicator: ^1.1.0
      //View the 3 Dots in left down Screens in OnBoarding Screens
      child: SmoothPageIndicator(
        controller: controller.pageController,
        onDotClicked: controller.dotNavigationClick,
        count: 3,


        //effect Changing  to moving to Screens & Appointed the Hight dot
        effect: ExpandingDotsEffect(
          // if is dark mode Colors is Light not is Dark
          activeDotColor: dark ? TColors.light: TColors.dark ,
          dotHeight: 6
      ),
      ),
    );
  }
}