import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_store/features/shop/screens/store/store.dart';
import 'package:my_store/utils/helpers/helper_functions.dart';
import 'features/personalization/screens/settings/settings.dart';
import 'features/shop/screens/home/home.dart';
import 'features/shop/screens/wishlist/wishlist.dart';
import 'utils/constants/colors.dart';


/// `NavigationMenu` is a **Widget** that represents the bottom navigation bar in the application.
/// It relies on **GetX** to manage state and displays different screens based on the selected item.
class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {

    /// Create and manage **NavigarionController** using GetX.
    final controller = Get.put(NavigarionController());
    /// Check if dark mode is enabled or not.
    final darkMode = THelperFunctions.isDarkMode(context);


    return Scaffold(
      /// Bottom navigation bar
      /// Use Obx to SetState  to onDestinationSelected UpDate Vale index
      bottomNavigationBar: Obx(() => NavigationBar(
          height: 80,
          elevation: 0,
          selectedIndex: controller.selectedIndex.value,
          /// Click a item in Navigation Update a selectedIndex rustle
          onDestinationSelected: (index) => controller.selectedIndex.value = index,
           ///mange is if a darkMode or light Mode
           backgroundColor: darkMode ? TColors.black : Colors.white,

           indicatorColor: darkMode? TColors.white.withOpacity(0.1) : TColors.black.withOpacity(0.1),
            /// Navigation bar elements:Home , Store , Wishlist & Profile
           destinations: const [
          NavigationDestination(icon: Icon(Iconsax.home), label: 'Home'),
          NavigationDestination(icon: Icon(Iconsax.shop), label: 'Store'),
          NavigationDestination(icon: Icon(Iconsax.heart), label: 'Wishlist'),
          NavigationDestination(icon: Icon(Iconsax.user), label: 'Profile'),
            ]
        ),
      ),

      ///Use Obx to redraw a body according to the selected page
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
    );
  }
}
///This is Class Mange and Controller NavigationBar
class NavigarionController extends GetxController{

/// selectedIndex = 0 this is ming a Home Screen is Show
  ///
  final Rx<int> selectedIndex = 0.obs;

  ///List Screen in NavigationBar
  final screens = [const HomeScreen() , const StoreScreen(), const FavouriteScreen(),const SettingsScreen()];

}

