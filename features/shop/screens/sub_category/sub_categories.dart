import 'package:flutter/material.dart';
import 'package:my_store/common/widgets/appbar/appbar.dart';
import 'package:my_store/common/widgets/products/product_cards/product_card_horizantal.dart';
import 'package:my_store/common/widgets/products/product_cards/t_rounded_image.dart';
import 'package:my_store/common/widgets/texts/section_heading.dart';
import 'package:my_store/utils/constants/image_strings.dart';

import '../../../../utils/constants/sizes.dart';


class SubCategoriesScreen extends StatelessWidget {
  const SubCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: const TAppBar(title: Text('Sports shirts'), showBackArrow: true,),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              const TRoundedImage(width: double.infinity, imageUrl: TImages.promoBanner3, applyImageRadius: true,),
              const SizedBox(height: TSizes.spaceBtwItems,),

              Column(
                children: [
                  TSectionHeading(title: 'Sports shirts', onPressed: (){},),
                  const SizedBox(height: TSizes.spaceBtwItems / 2,),

                  SizedBox(
                    height: 120,
                    child: ListView.separated(
                      itemCount: 4,
                      scrollDirection: Axis.horizontal,
                      separatorBuilder: (context, index) => const SizedBox(width: TSizes.spaceBtwSections,),
                      itemBuilder: (context, index) => const TProductCardHorizantal(),
                    ),
                  ),
                  
                ],
              )
            ],

          ),
        ),
      ),
    );
  }
}
