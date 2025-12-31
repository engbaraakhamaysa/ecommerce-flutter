import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_store/features/shop/screens/cart/cart.dart';
import 'package:my_store/utils/helpers/helper_functions.dart';

import '../../../../utils/constants/colors.dart';

class TCartCountrerIcon extends StatelessWidget {
  const TCartCountrerIcon({
    super.key,
    this.iconColor,
    required this.onPressed, this.counterBgColor, this.counterTextColor,
  });

  final Color? iconColor, counterBgColor, counterTextColor;
  final VoidCallback onPressed;


  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Stack(
      children: [

        IconButton(onPressed: () => Get.to(() => const CartScreen()) , icon:  Icon(Iconsax.shopping_bag, color: iconColor)),
        Positioned(
          right: 0,
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
                color: counterBgColor ?? (dark ? TColors.white : TColors.black),
                borderRadius: BorderRadius.circular(100)
            ),
            child: Center(
              child: Text('2',style: Theme.of(context).textTheme.labelLarge!.apply(color: counterTextColor),),///,fontSizeFactor: 0.8
            ),
          ),
        )

      ],
    );
  }
}

