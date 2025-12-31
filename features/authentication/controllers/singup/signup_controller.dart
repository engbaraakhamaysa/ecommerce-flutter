
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:my_store/data/repositories/authentication/authentication_repository.dart';
import 'package:my_store/data/repositories/user/user_repository.dart';
import 'package:my_store/features/authentication/models/user_model.dart';
import 'package:my_store/features/authentication/screens/signup/verify_email.dart';
import 'package:my_store/utils/popups/full_screen_loader.dart';
import 'package:my_store/utils/popups/loaders.dart';



class SingupController extends GetxController{
  static SingupController get instance => Get.find();

  final hidePassword = true.obs;
  final privacyPolicy = true.obs;
  final email = TextEditingController();
  final lastName = TextEditingController();
  final username = TextEditingController();
  final password = TextEditingController();
  final firstName = TextEditingController();
  final phoneNumber = TextEditingController();
  GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();


   void singup() async{
    try{
      // final isConnected  = await NetworkManager.instance.isConnected();


      // TFullScreenLoader.openLoadingDialog('We are processing your information...', TImages.docerAnimation);
      if(!signupFormKey.currentState!.validate()){
        // TFullScreenLoader.stopLoading();
        return;
      }
      
      if(!privacyPolicy.value){
        TLoaders.warningSnackBar(
          title: 'Accept Privacy Policy',
          message: 'In order to create account, you must have read and accept the privacy Policy & Terms of Use',

        );
        return;
      }

      final userCredential = await AuthenticationRepository.instance.registerWithEmailAndPassword(email.text.trim(), password.text.trim());

      final newUser = UserModel(
        id: userCredential.user!.uid,
        firstName: firstName.text.trim(),
        lastName: lastName.text.trim(),
        username: username.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        profilePicture: '',
        email: email.text.trim(),
      );


      final userRepository = Get.put(UserRepository());
      await userRepository.saveUserRecord(newUser);

      // TFullScreenLoader.stopLoading();


      TLoaders.successSnackBar(title: 'Congratulations' , message: 'Your account has been created! Verify email to continue.');

      Get.to(() =>  VerifyEmailScreen(email: email.text.trim(),));



     



    }catch(e){
      TFullScreenLoader.stopLoading();

      TLoaders.errorSnackBar(title: 'Oh Snap!)' , message: e.toString());
      print(e);

    }
  }
}