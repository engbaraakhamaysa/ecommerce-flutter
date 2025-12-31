import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'package:my_store/utils/helpers/helper_functions.dart';
import '../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../common/widgets/custom_shapes/curved_edges/curved_edges_widget.dart';
import '../../../../../common/widgets/icons/t_circular_icon.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';



class TProductImageSlider extends StatelessWidget {
  const TProductImageSlider({
    super.key,

  });


  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return TCurvedEdgeWidget(
      child: Container(

        color: dark ? TColors.darkGrey : TColors.light,
        child:  Stack(
          children: [
            ///Main Large Image
            const SizedBox(height: 400,child: Padding(
                padding: EdgeInsets.all(TSizes.productImageRadius * 2),
                child: Center(child:ModelViewer(
                  // backgroundColor: Color.fromARGB(255, 0, 0, 0),
                  backgroundColor: Colors.white,
                  src: 'assets/hoodie.glb',
                  alt: 'A 3D model of an astronaut',
                  ar: true,
                  arModes: ['scene-viewer', 'webxr', 'quick-look'],
                  autoRotate: true,
                  iosSrc: 'https://modelviewer.dev/shared-assets/models/Astronaut.usdz',
                  disableZoom: true,
                ),)
            )
            ),

            ///Image Slider
            // Positioned(
            //   right: 0,
            //   bottom: 30,
            //   left: TSizes.defaultSpace,
            //   child: SizedBox(
            //     height: 80 ,
            //     child: ListView.separated(
            //         itemCount: 6,
            //         shrinkWrap: true,
            //         scrollDirection: Axis.horizontal,
            //         physics: const AlwaysScrollableScrollPhysics(),
            //         separatorBuilder: (_,__) => const SizedBox(width: TSizes.spaceBtwItems,),
            //         itemBuilder: (_,index) => TRoundedImage(
            //           width: 80,
            //           backgroundColor: dark ? TColors.dark : Colors.white,
            //           border: Border.all(color: TColors.primary),
            //           padding: const EdgeInsets.all(TSizes.sm),
            //           imageUrl: TImages.productImage6,
            //         )
            //
            //
            //     ),
            //   ),
            // ),


            ///Appbar Icons
            const TAppBar(
              showBackArrow: true,
              actions: [
                TCircularIcon(icon: Iconsax.heart5,color: Colors.red,)
              ],
            )

          ],
        ),

      ),
    );
  }
}