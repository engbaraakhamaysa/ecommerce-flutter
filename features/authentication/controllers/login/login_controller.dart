

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:my_store/data/repositories/authentication/authentication_repository.dart';
import 'package:my_store/features/personalization/controllers/user_controller.dart';
import 'package:my_store/utils/popups/full_screen_loader.dart';
import 'package:my_store/utils/popups/loaders.dart';

import '../../../../utils/constants/image_strings.dart';

class LoginController extends GetxController{

  final rememberMe = false.obs;
  final hidePassword = true.obs;
  final localStorage = GetStorage();
  final email = TextEditingController();
  final password = TextEditingController();
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final userController = Get.put(UserController());

  // @override
  // void onInit(){
  //   email.text = localStorage.read('REMEMBER_ME_EMAIL');
  //   password.text = localStorage.read('REMEMBER_ME_PASSWORD');
  //   super.onInit();
  // }

  Future<void> emailAndPasswordSingIn() async{
    try{
      TFullScreenLoader.openLoadingDialog('Logging you in ....', TImages.docerAnimation);

      if(!loginFormKey.currentState!.validate()){
        TFullScreenLoader.stopLoading();
            return;
      }

      if(rememberMe.value){
        localStorage.write('REMEMBER_ME_EMAIL', email.text.trim());
        localStorage.write('REMEMBER_ME_PASSWORD', password.text.trim());
      }

      final userCredentials = await AuthenticationRepository.instance.loginWithEmailAndPassword(email.text.trim(), password.text.trim());


      TFullScreenLoader.stopLoading();

      AuthenticationRepository.instance.screenRedirect();


    }catch(e){
      TFullScreenLoader.stopLoading();
      TLoaders.errorSnackBar(title: 'Oh Snap!',message: e.toString());
    }
  }

  Future<void> googleSignIn() async{


    try{

      //TFullScreenLoader.openLoadingDialog('Logging you in...', TImages.docerAnimation);


      //Google Authentication
      final userCredentials = await AuthenticationRepository.instance.signInWithGoogle();

      // Save User Record
      await userController.saveUserRecord(userCredentials);

      AuthenticationRepository.instance.screenRedirect();

      //TFullScreenLoader.stopLoading();

    }catch(e){

      TLoaders.errorSnackBar(title: 'Oh Snap',message: e.toString());





    }

  }


}