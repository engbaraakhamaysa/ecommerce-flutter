import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:my_store/data/repositories/user/user_repository.dart';
import 'package:my_store/features/authentication/screens/login/login.dart';
import 'package:my_store/features/authentication/screens/onboarding/onboarding.dart';
import 'package:my_store/features/authentication/screens/signup/verify_email.dart';
import 'package:my_store/navigation_menu.dart';


class AuthenticationRepository extends GetxController{
  static AuthenticationRepository get instance => Get.find();

  final deviceStorage = GetStorage();
  final  _auth = FirebaseAuth.instance;


  User? get authUser => _auth.currentUser;



  @override
  void onReady(){
    FlutterNativeSplash.remove();
    screenRedirect();
  }

  screenRedirect() async {

    final user = _auth.currentUser;

    if(user !=null){
      if(user.emailVerified){
        
        Get.offAll(() => NavigationMenu());
        
      }else{

        Get.offAll(() => VerifyEmailScreen(email: _auth.currentUser?.email,));

      }
    }else{


      if(kDebugMode){
        print('================================ GET STORAGE ================================');
        print(deviceStorage.read('IsFirstTime'));
      }

      deviceStorage.writeIfNull('IsFirstTime', true);
      deviceStorage.read('IsFirstTime') != true ? Get.offAll(() => const LoginScreen() ): Get.offAll(const OnBoardingScreen());

    }



  }
    /* ------------------------------- Email & Password sign-in -------------------------------*/

    /// [EmailAuthentication] - SingIn


  Future<UserCredential> loginWithEmailAndPassword(String email, String password) async{
    try{
      return await _auth.signInWithEmailAndPassword(email: email, password: password);

    }catch(e){

      throw 'Something went wrong. Please try again';

    }
  }


    /// [EmailAuthentication] - REGISTER

    Future<UserCredential> registerWithEmailAndPassword(String email, String password) async {
      try {
        return await _auth.createUserWithEmailAndPassword(email: email, password: password);
      } catch (e) {
        throw 'Something went wrong. Please try again';
      }
    }

    // Emil Verification

    Future<void> sendEmailVerification() async{
      try{
        await _auth.currentUser?.sendEmailVerification();
      }catch(e){
        throw 'Something went wrong. Please try again';
      }
    }


    //Forget Password
  Future<void> sendPasswordRestEmail (String email) async{
    try{

      await _auth.sendPasswordResetEmail(email: email);

    }catch(e){

      throw 'Something went wrong. Please try again';

    }
  }


    Future<void> logout()async{
      try{
        await GoogleSignIn().signOut();
        await FirebaseAuth.instance.signOut();
        Get.offAll(() => LoginScreen());
      }catch(e){
        throw 'Something wnt wrong. Please try again';
      }
    }


    // Google SingIn

  Future<UserCredential> signInWithGoogle() async{

    try{

      final GoogleSignInAccount? userAccount = await GoogleSignIn().signIn();

      final GoogleSignInAuthentication? googleAuth = await userAccount?.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken
      );

      return await _auth.signInWithCredential(credential);

    }catch(e){
      throw 'Something wnt wrong. Please try again';
    }
  }



  Future<void> reAuthenticateWithEmailAndPassword(String email, String password) async{
    try{
      AuthCredential credential = EmailAuthProvider.credential(email: (email), password: password);

      await _auth.currentUser!.reauthenticateWithCredential(credential);
    }catch(e){
      throw 'Something wnt wrong. Please try again';
    }
  }

  Future<void> deleteAccount() async{
    try{
      await UserRepository.instance.removeUserRecord(_auth.currentUser!.uid);
      await _auth.currentUser?.delete();
    }catch(e){
      throw 'Something wnt wrong. Please try again';
    }
  }





}