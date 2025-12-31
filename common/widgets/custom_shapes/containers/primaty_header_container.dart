import 'package:flutter/material.dart';

import '../../../../utils/constants/colors.dart';
import '../curved_edges/curved_edges_widget.dart';
import 'circular_container.dart';


class TPrimaryHeaderContainer extends StatelessWidget {
  const TPrimaryHeaderContainer({
    super.key, required this.child,
  });
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return TCurvedEdgeWidget(


          child: Container(
            ///Color a Container is Primary
            color: TColors.primary,


            // padding: const EdgeInsets.only(bottom: 0),
            // padding: const EdgeInsets.all(0),
      ///Use Stack b.c I need a Circle above a Second Circle
      child: Stack(
        children: [
          ///Circle One
          ///Use Portioned to Mov a TCircularContainer in the required place
          Positioned(
              top: -150,
              right: -250,
              child: TCircularContainer(
                backgorundColor: TColors.textWhite.withOpacity(0.1),
              )),
          ///Circle Tow
          ///Use Portioned to Mov a TCircularContainer in the required place
          Positioned(
              top: 100,
              right: -300,
              child: TCircularContainer(
                backgorundColor: TColors.textWhite.withOpacity(0.1),
              )),
          child,
        ],
      ),
    )








    );
  }
}
