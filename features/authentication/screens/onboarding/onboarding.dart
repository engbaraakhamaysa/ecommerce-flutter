import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_store/features/authentication/controllers/onboarding/onbording_controller.dart';
import 'package:my_store/features/authentication/screens/onboarding/onboarding_page.dart';
import 'package:my_store/features/authentication/screens/onboarding/onbording_skip.dart';
import 'package:my_store/utils/constants/image_strings.dart';
import 'package:my_store/utils/constants/sizes.dart';
import 'package:my_store/utils/constants/text_strings.dart';
import 'package:my_store/utils/device/device_utility.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_store/utils/helpers/helper_functions.dart';
import '../../../../utils/constants/colors.dart';
import 'onboarding_dot_navigation.dart';


class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingController());


    return  Scaffold(
      // Use Stack to arrange items on top of each other
      body: Stack(
        children: [

          //Use The PageView in BoardingPages can Swipe The Pages
          PageView(

            //this controller help to to view a page and how number pages and  what state page

            controller: controller.pageController,
            // onPageChange When you do swipe the page to Update States to Controller
            onPageChanged: controller.updatePageIndicator,
            children: const[
              //first page view
              OnBoardingPage(
                image: TImages.onBoardingImage1,
                title: TTexts.onBoardingTitle1,
                subTitle: TTexts.onBoardingSubTitle1,
              ),

              //Second page view

              OnBoardingPage(
                image: TImages.onBoardingImage2,
                title: TTexts.onBoardingTitle2,
                subTitle: TTexts.onBoardingSubTitle2,
              ),


              //Thread page View
              OnBoardingPage(
                image: TImages.onBoardingImage3,
                title: TTexts.onBoardingTitle3,
                subTitle: TTexts.onBoardingSubTitle3,
              ),

            ],
          ),

          // Skip Button Widget
          const OnBoardingSkip(),

          // Dot Navigation SmoothPageIndicator
          const OnBoardingDotNavigation(),

          //Circular NextButton Widget
          const OnBoardingNextButton()


        ],
      )


    );
  }
}

class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // use the THelperFunction Know How is mode is dark or light
    final dark = THelperFunctions.isDarkMode(context);
    // use positioned b.c mov the next button to right down screen
    return Positioned(
        right: TSizes.defaultSpace,
        bottom: TDeviceUtils.getBottomNavigationBarHeight(),
        child: ElevatedButton(
            onPressed: () => OnBoardingController.instance.nextPage(),
            //use styleForm  change the shape to Circle & backgroundColor based to result  in the dark variable
            style: ElevatedButton.styleFrom(shape: const CircleBorder(), backgroundColor: dark ? TColors.primary : Colors.black),
            child: const Icon(Iconsax.arrow_right_3)
        )
    );
  }
}





