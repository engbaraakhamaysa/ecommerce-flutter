import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:my_store/features/authentication/screens/login/login.dart';



class OnBoardingController extends GetxController{

  static OnBoardingController get instance => Get.find();

  // PageController is Controlled Move between Screens
  final pageController = PageController();
  // The currentPageIndex is observable variable means automatically when changed
  Rx<int> currentPageIndex = 0.obs;

  // this updatePageIndicator Update the result in (index) to swipe between pages
  void updatePageIndicator(index) => currentPageIndex.value = index;

  // Jump to specific dot selected page
  void dotNavigationClick(index) {
    currentPageIndex.value = index;
    pageController.jumpTo(index);
  }
  //Go to The next screen to cliced a button NextButton
  void nextPage()  {

    if(currentPageIndex.value == 2){
      final storage = GetStorage();

      if(kDebugMode){
        print('================================ GET STORAGE NEXT BUTTON ================================');
        print(storage.read('IsFirstTime'));
      }


      storage.write('IsFirstTime',false);
      Get.offAll(const LoginScreen());
    }else{
      int page = currentPageIndex.value + 1;
      pageController.jumpToPage(page);
    }
  }

  //Update Current Index and jump to the lost Page
  void skipPage()  {
    currentPageIndex.value = 2;
    pageController.jumpToPage(2);

  }
}
