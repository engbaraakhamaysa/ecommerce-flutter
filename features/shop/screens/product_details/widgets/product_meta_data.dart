import 'package:flutter/material.dart';
import 'package:my_store/common/widgets/images/t_rounded_image.dart';
import 'package:my_store/common/widgets/products/product_cards/rounded_container.dart';
import 'package:my_store/common/widgets/texts/prodcut_price_text.dart';
import 'package:my_store/common/widgets/texts/product_title_text.dart';
import 'package:my_store/common/widgets/texts/t_brand_title_with_verified_icon.dart';
import 'package:my_store/utils/helpers/helper_functions.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/enums.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';




class TProductMateData extends StatelessWidget {
  const TProductMateData({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = THelperFunctions.isDarkMode(context);
    return  Column(

      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        /// Price & Sale Price
        Row(
          children: [
            /// Sale Tage
            TRoundedContainer(
              radius: TSizes.sm,
              padding:  const EdgeInsets.symmetric(horizontal: TSizes.sm,vertical: TSizes.xs),
              backgroundColor: TColors.secondary.withOpacity(0.8),
              child: Text('25%', style: Theme.of(context).textTheme.labelLarge!.apply(color: TColors.black),),
            ),

            const SizedBox(width: TSizes.spaceBtwItems,),


            ///Price
            Text('\$250', style: Theme.of(context).textTheme.titleSmall!.apply(decoration: TextDecoration.lineThrough),),
            const SizedBox(width:  TSizes.spaceBtwItems,),
            const TProductPriceText(price:'175', isLarge: true,),

          ],
        ),

        const SizedBox(height: TSizes.spaceBtwItems /1.5,),


        /// Title
        const TProductTitleText(title: 'Green Nike Sports Shirt'),
        const SizedBox(height: TSizes.spaceBtwItems /1.5,),

        /// Stock Status
        Row(
          children: [
            const TProductTitleText(title: 'Status'),
            const SizedBox(width: TSizes.spaceBtwItems,),
            Text('In Stock',style: Theme.of(context).textTheme.titleMedium,),
          ],
        ),

        const SizedBox(height: TSizes.spaceBtwItems /1.5,),

        /// Brand

         Row(
          children: [
            TCircularImage(
              image: TImages.shoeIcon,
              widht: 32,
              height: 32,
              overlayColor: darkMode ? TColors.white : TColors.black,

            ),
            const TBrandTitleWithVerifiedIcon(title: 'Nike',brandTextSize: TextSizes.medium,),
          ],
        )



      ],




    );
  }
}
