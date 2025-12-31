

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:my_store/data/repositories/authentication/authentication_repository.dart';
import 'package:my_store/features/authentication/screens/password_configurauion/reset_password.dart';
import 'package:my_store/utils/popups/full_screen_loader.dart';

import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/popups/loaders.dart';

class ForgetPasswordController extends GetxController{
  static ForgetPasswordController get instance => Get.find();

  final email = TextEditingController();
  GlobalKey<FormState> forgetPasswordFormKey = GlobalKey<FormState>();


  sendPasswordRestEmail() async {
    try{
      TFullScreenLoader.openLoadingDialog('Processing your request....', TImages.docerAnimation);


      if(!forgetPasswordFormKey.currentState!.validate()){
        TFullScreenLoader.stopLoading();
        return;
      }

      await AuthenticationRepository.instance.sendPasswordRestEmail(email.text.trim());
      TFullScreenLoader.stopLoading();
      TLoaders.successSnackBar(title: 'Email Sent',message: 'Email Link Sent to Reset Your Password'.tr);

      Get.to(() => ResetPasswordScreen(email: email.text.trim()));
    } catch(e) {
      TFullScreenLoader.stopLoading();
      TLoaders.errorSnackBar(title: 'Oh Snap',message: e.toString());


    }
  }

  resendPasswordRestEmail(String email) async {
    try{
      TFullScreenLoader.openLoadingDialog('Processing your request....', TImages.docerAnimation);

      await AuthenticationRepository.instance.sendPasswordRestEmail(email);
      TFullScreenLoader.stopLoading();
      TLoaders.successSnackBar(title: 'Email Sent',message: 'Email Link Sent to Reset Your Password'.tr);


    } catch(e) {
      TFullScreenLoader.stopLoading();
      TLoaders.errorSnackBar(title: 'Oh Snap',message: e.toString());


    }
  }
}