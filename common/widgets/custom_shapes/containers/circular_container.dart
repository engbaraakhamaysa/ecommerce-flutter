import 'package:flutter/material.dart';
import 'package:my_store/utils/constants/colors.dart';


///This Widget Can be Reuse to blued a Nuther sheep
class TCircularContainer extends StatelessWidget {
  const TCircularContainer({
    super.key,
    this.child,
    this.width = 400,
    this.height = 400,
    this.radius = 400,
    this.padding = 0,
    this.margin,
    this.backgorundColor = TColors.white,
  });

  final double? width;
  final double? height;
  final double radius;
  final double padding;
  final EdgeInsets? margin;
  final Widget? child;
  final Color backgorundColor;


  @override
  Widget build(BuildContext context) {
    ///Basic Packaging to Container b.c i need controller to width and hight a Round shape
    return Container(
      width: width,
      height: height,
      margin: margin,
      padding:  EdgeInsets.all(padding),
      /// decoration important b.c I need shape circular
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: backgorundColor,
      ),

      child: child,
    );
  }
}