import 'package:flutter/material.dart';
import 'package:my_store/common/styles/spacing_styles.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/helpers/helper_functions.dart';
/// this Widget use to Success an presses is Don I need in This Widget a title and subtitle an image and where are you going in onPressed
class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key, required this.image, required this.title, required this.subTitle, required this.onPressed});
  final String image,title,subTitle;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      /// Use  SingleChildScrollView in the dives small screen can Scroll up & down
      body: SingleChildScrollView(


        child: Padding(
          padding: TSpacingStyle.paddingWithAppBarHeight * 2 ,

          child: Column(
            children: [
              ///First Children is A image get a image in assets use THelperFunctions Know a widht dives
              Image(image:  AssetImage(image) , width: THelperFunctions.screenWidth() * 0.6,),


              const SizedBox(height: TSizes.spaceBtwSections,),

              ///Simple Text Center in Screen and Type Text is Head line Medium
              Text(title, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center,),

              const SizedBox(height: TSizes.spaceBtwItems,),

              ///Simple Text Center in Screen and Type Text is label Large
              Text(subTitle,style: Theme.of(context).textTheme.labelLarge, textAlign: TextAlign.center,),

              const SizedBox(height: TSizes.spaceBtwItems,),

              ///on Pressed is Veritable b.c For Reuse This Widget
              SizedBox(width: double.infinity,child: ElevatedButton( onPressed: onPressed, child: const Text(TTexts.tContinue)) ,),

            ],
          ),
        ),
      ),
    );
  }
}
