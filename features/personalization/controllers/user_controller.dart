
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:my_store/data/repositories/authentication/authentication_repository.dart';
import 'package:my_store/data/repositories/user/user_repository.dart';
import 'package:my_store/features/authentication/models/user_model.dart';
import 'package:my_store/features/authentication/screens/login/login.dart';
import 'package:my_store/utils/popups/full_screen_loader.dart';
import 'package:my_store/utils/popups/loaders.dart';

import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/sizes.dart';
import '../screens/profile/widgers/re_authenticate_user_login_form.dart';

class UserController extends GetxController{

  static UserController get instance => Get.find();

  //final profileLoading = false.obs;
  Rx<UserModel> user = UserModel.empty().obs;
  final userRepository = Get.put(UserRepository());


  final hidePassword = false.obs;
  final verifyEmail = TextEditingController();
  final verifyPassword = TextEditingController();

  GlobalKey<FormState> reAuthFormKey = GlobalKey<FormState>();


  @override
  void onInit() {
    super.onInit();
    fetchUserRecord();
  }

  Future<void> fetchUserRecord() async{

    try{

     // profileLoading.value = true;
      final user = await userRepository.fetchUserDetails();
      this.user(user);

    }catch(e) {
      user(UserModel.empty());
    }
    // finally{
    //   profileLoading.value = false;
    // }
  }







  Future<void> saveUserRecord(UserCredential? userCredentials) async{
    
    try{

      //Refresh User Record
      await fetchUserRecord();

      if(user.value.id.isEmpty){

      if(userCredentials != null){
        final nameParts = UserModel.nameParts(userCredentials.user!.displayName ?? '');
        final username = UserModel.generateUsername(userCredentials.user!.displayName ?? '');

        //Map Data
        final user = UserModel(
          id: userCredentials.user!.uid,
          firstName: nameParts[0],
          lastName: nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '',
          username: username,
          email: userCredentials.user!.email ?? '',
          phoneNumber: userCredentials.user!.phoneNumber ?? '',
          profilePicture: userCredentials.user!.photoURL ?? '',

        );

        await userRepository.saveUserRecord(user);
      }
      }




      
    }catch(e){

      TLoaders.warningSnackBar(title: 'Data not saved',message: 'Something went wrong while saving your information');

    }

  }


  void deleteAccountWarningPopup(){
    Get.defaultDialog(
      contentPadding: EdgeInsets.all(TSizes.md),
      title: "Delete Account",
      middleText: 'Are you sure you want to delete your account permanently? This action is not reversible and all of your data Will be removed permanently',
      confirm: ElevatedButton(
        onPressed: () async => deleteUserAccount(),
        style: ElevatedButton.styleFrom(backgroundColor: Colors.red,side: const BorderSide(color: Colors.red)),
        child: const Padding(padding: EdgeInsets.symmetric(horizontal: TSizes.lg),child: Text('Delete'),),
      ),
      cancel: OutlinedButton(
        child: const Text('Cancel'),
        onPressed: () => Navigator.of(Get.overlayContext!).pop(),
      )
    );
  }

  void deleteUserAccount() async {

    try{
      TFullScreenLoader.openLoadingDialog('Processing', TImages.docerAnimation);

      final auth = AuthenticationRepository.instance;
      final prvider = auth.authUser!.providerData.map((e) => e.providerId).first;

      if(prvider.isNotEmpty){

        if(prvider == 'google.com'){
          await auth.signInWithGoogle();
          await auth.deleteAccount();
          TFullScreenLoader.stopLoading();

        }else if(prvider == 'password'){
          TFullScreenLoader.stopLoading();

          Get.to(() => const ReAuthLoginForm());

        }

      }
    }catch(e){
      TFullScreenLoader.stopLoading();
      TLoaders.warningSnackBar(title: 'Oh Snap!',message: e.toString());
    }

  }



  Future<void> reAuthenticateEmailAndPasswordUser() async{


    try {
      TFullScreenLoader.openLoadingDialog('Processing...', TImages.docerAnimation);

      if(!reAuthFormKey.currentState!.validate()){
        TFullScreenLoader.stopLoading();
            return;
      }

      await AuthenticationRepository.instance.reAuthenticateWithEmailAndPassword(verifyEmail.text.trim() ,verifyPassword.text.trim());

      await AuthenticationRepository.instance.deleteAccount();
      TFullScreenLoader.stopLoading();

      Get.offAll(()  => LoginScreen());

    }catch(e){
      TFullScreenLoader.stopLoading();
      TLoaders.warningSnackBar(title: 'Oh Snap!', message: e.toString());
    }

  }

  uploadUserProfilePicture() async{

    try{

      final image = await ImagePicker().pickImage(source: ImageSource.gallery,imageQuality: 70,maxHeight: 512,maxWidth: 512);
      if(image != null){
        final imageUrl = await userRepository.uploadImage('Users/Images/Profile/', image);

        Map<String,dynamic> json = {'ProfilePicture': imageUrl};
        await userRepository.updateSingleField(json);


        user.value.profilePicture = imageUrl;
        TLoaders.successSnackBar(title: 'Congratulations',message: 'Your Profile Image has been updated!');

    }

    }catch(e){
      TLoaders.errorSnackBar(title: 'Oh Snap',message: 'Something went worng: $e');
    }
  }








}