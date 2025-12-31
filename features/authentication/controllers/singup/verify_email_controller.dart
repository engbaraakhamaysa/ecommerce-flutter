import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:my_store/common/widgets/success_screen/success_screen.dart';
import 'package:my_store/data/repositories/authentication/authentication_repository.dart';
import 'package:my_store/utils/constants/text_strings.dart';
import 'package:my_store/utils/popups/loaders.dart';

import '../../../../utils/constants/image_strings.dart';

class VerifyEmailController extends GetxController {
  static VerifyEmailController get instance => Get.find();

  @override
  void onInit() {
    sendEmailVerification();
    sentTimerForAutoRedirect();
    checkEmailVerificationStatus();
    super.onInit();
  }


  void sendEmailVerification() async {
    try {
      await AuthenticationRepository.instance.sendEmailVerification();
      TLoaders.successSnackBar(
          title: 'Email Sent',
          message: 'Please Check your inbox and verify your email.');
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  sentTimerForAutoRedirect() {
    Timer.periodic(Duration(seconds: 1), (timer) async {
      await FirebaseAuth.instance.currentUser?.reload();
      final user = FirebaseAuth.instance.currentUser;
      if (user?.emailVerified ?? false) {
        timer.cancel();
        Get.off(() =>
            SuccessScreen(
              image: TImages.staticSuccessIllustration,
              title: TTexts.accountCreatedTitle,
              subTitle: TTexts.accountCreatedSubTitle,
              onPressed: () => AuthenticationRepository.instance.screenRedirect(),
            ));
      }
    });
  }


  checkEmailVerificationStatus() async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null && currentUser.emailVerified) {
      Get.off(() =>
          SuccessScreen(
            image: TImages.staticSuccessIllustration,
            title: TTexts.accountCreatedTitle,
            subTitle: TTexts.accountCreatedSubTitle,
            onPressed: () => AuthenticationRepository.instance.screenRedirect,
          ));
    }
  }
}


