import 'package:flutter/material.dart';

class HomeBottonNavBar extends BottomNavigationBarItem {
  HomeBottonNavBar({
    required String label,
    required activeAsset,
    required inactiveAsset,
    double iconWidth = 18,
    double iconHeight = 18,
    double margenTop = 20,
  }) : super(
         icon: Container(
           margin: EdgeInsets.only(top: margenTop, bottom: 5),
           child: Image.asset(
             inactiveAsset,
             width: iconWidth,
             height: iconHeight,
           ),
         ),

         activeIcon: Container(
           margin: EdgeInsets.only(top: margenTop, bottom: 5),
           child: Image.asset(
            
             activeAsset,
             width: iconWidth,
             height: iconHeight,
           ),
         ),
         label: label,
       );
}
