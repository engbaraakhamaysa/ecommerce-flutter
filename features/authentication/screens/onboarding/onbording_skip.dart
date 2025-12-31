import 'package:flutter/material.dart';
import 'package:my_store/features/authentication/controllers/onboarding/onbording_controller.dart';

import '../../../../../../utils/constants/sizes.dart';
import '../../../../../../utils/device/device_utility.dart';
class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    //use positioned to move the "skip" to AppBar left Direction
    return Positioned(
      //Use TDeviceUtils Know how Height the Device High
      top: TDeviceUtils.getAppBarHeight(),
      //Distance Form Right Side
      right: TSizes.defaultSpace,

      child: TextButton(
          onPressed: () => OnBoardingController.instance.skipPage(),
          child: const Text('Skip')
      ),
    );
  }
}
