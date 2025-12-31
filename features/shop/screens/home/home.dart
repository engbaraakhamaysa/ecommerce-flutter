import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_store/common/widgets/layouts/grid_layout.dart';
import 'package:my_store/features/shop/screens/all_products/all_products.dart';
import 'package:my_store/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:my_store/features/shop/screens/home/widgets/home_categories.dart';
import 'package:my_store/features/shop/screens/home/widgets/promo_slider.dart';
import '../../../../common/widgets/custom_shapes/containers/primaty_header_container.dart';
import '../../../../common/widgets/custom_shapes/containers/search_container.dart';
import '../../../../common/widgets/products/product_cards/product_card_vertical.dart';
import '../../../../common/widgets/texts/section_heading.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});



  @override
  Widget build(BuildContext context) {
    List<String> productImages = [
      'assets/images/product1.png',
      'assets/images/product2.png',
      'assets/images/product3.png',
      'assets/images/product4.png',
    ];

    return   Scaffold(
      ///Use SingleChildScrollView : to Be Can Scroll the Home Page View to Up & Down
      body: SingleChildScrollView(
        child: Column(
          children: [
            ///Header
            const TPrimaryHeaderContainer(
              child: Column(
                children: [

                  ///Appbar
                  THomeAppBar(),
                  SizedBox(height: TSizes.spaceBtwSections,),

                  /// Searchbar
                  TSearchContainer(text: 'Search in Store',),
                  SizedBox(height: TSizes.spaceBtwSections,),
                  
                  ///Categories
                  Padding(
                    padding: EdgeInsets.only(left: TSizes.defaultSpace),
                    child: Column(
                      children: [

                        ///Heading
                        TSectionHeading(title: 'Popular Categories', showActionButton: false, textColor: Colors.white,),
                        SizedBox(height: TSizes.spaceBtwItems,),


                        ///Categories
                        THomeCategories(),
                        SizedBox(height: TSizes.spaceBtwSections,),

                      ],
                    ),


                  )


                ],
              )
            ),

            ///Body
            Padding(
              padding: const EdgeInsets.all(TSizes.defaultSpace),
              child: Column(
                children: [

                  /// Promo Slider
                  const TPromoSlider(banners: [TImages.banner3,TImages.promoBanner1,TImages.banner3],),
                  const SizedBox(height: TSizes.spaceBtwItems,),




                  /// Heading
                  TSectionHeading(title: 'Popular Products',onPressed: () => Get.to(() => const AllProducts()),),
                  const SizedBox(height: TSizes.spaceBtwItems,),








                  /// Popular Products
                  TGridLayout(itemCount: 1, itemBuilder:(_,index) => const TProductCardVertical(), ),
















                ],
              ),

            ),











          ],
        ),
      ),
    );
  }
}

















