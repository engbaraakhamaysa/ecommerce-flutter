import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

import '../../../../utils/constants/sizes.dart';


class TRoundedImage extends StatelessWidget {
  const TRoundedImage({
    super.key,
    this.width,
    this.height,
    required this.imageUrl,
    this.applyImageRadius = true,
    this.border,
    this.backgroundColor ,
    this.fit = BoxFit.contain,
    this.padding,
    this.isNetworkImage = false,
    this.onPressed,
    this.borderRadius = TSizes.md
  });
  
  
  
  final double? width, height;
  final String imageUrl;
  final bool applyImageRadius;
  final BoxBorder? border;
  final Color? backgroundColor;
  final BoxFit? fit;
  final EdgeInsetsGeometry? padding;
  final bool isNetworkImage;
  final VoidCallback? onPressed;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width,
        height: height,
        padding: padding,
        decoration: BoxDecoration(border: border, color: backgroundColor, borderRadius: BorderRadius.circular(borderRadius)),
        child: ClipRRect(
          borderRadius: applyImageRadius ? BorderRadius.circular(borderRadius): BorderRadius.zero,
          child: ModelViewer(
            //backgroundColor: Color.fromARGB(255, 0, 0, 0),
            backgroundColor: Colors.white,
            src: 'assets/hoodie.glb',
            alt: 'A 3D model of an astronaut',
            ar: true,
            arModes: ['scene-viewer', 'webxr', 'quick-look'],
            autoRotate: true,
            iosSrc: 'https://modelviewer.dev/shared-assets/models/Astronaut.usdz',
            disableZoom: true,
          ),
        ),
      ),
    );
  }
}











// child: Image(image: isNetworkImage ? NetworkImage(imageUrl) : AssetImage(imageUrl)  , fit: fit,),
// SizedBox(
// height: 400,
// width: double.infinity,
// child: const ModelViewer(
// backgroundColor: Color.fromARGB(255, 0, 0, 0),
// src: 'assets/hoodie.glb',
// alt: 'A 3D model of an astronaut',
// ar: true,
// arModes: ['scene-viewer', 'webxr', 'quick-look'],
// autoRotate: true,
// iosSrc: 'https://modelviewer.dev/shared-assets/models/Astronaut.usdz',
// disableZoom: true,
// ),
// ),

