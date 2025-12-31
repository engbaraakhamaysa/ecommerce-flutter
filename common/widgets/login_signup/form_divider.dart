import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/helpers/helper_functions.dart';

/// This Widget View (------ of Sing in With ----- )

class TFormDivider extends StatelessWidget {
  const TFormDivider({
    super.key, required this.dividerText,
  });
  final String dividerText;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);

    /// Use Row b.c items in same row
    return Row(

      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ///First Divider in the Row
        Flexible(child: Divider(color: dark ? TColors.darkGrey: TColors.grey, thickness: 0.5, indent: 60, endIndent: 5,)),
        /// Sound Text "orSignInWith" in the Row
        Text(TTexts.orSignInWith.capitalize!,style: Theme.of(context).textTheme.labelMedium,),
        ///Third Divider in the Row
        Flexible(child: Divider(color: dark ? TColors.darkGrey: TColors.grey, thickness: 0.5, indent: 5, endIndent: 60,)),
      ],
    );
  }
}