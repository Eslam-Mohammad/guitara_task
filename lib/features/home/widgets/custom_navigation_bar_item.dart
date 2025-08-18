import 'package:flutter/material.dart';

import 'active_icon.dart';
import 'inActive_icon.dart';

class CustomNavigationBarItem extends StatelessWidget {
  const CustomNavigationBarItem({super.key,
    required this.activeIconPath,
    required this.inActiveIconPath,
    required this.title,
    required this.unReadCount,
    required this.isSelected,
  });

  final String  activeIconPath ;
  final String inActiveIconPath ;
  final String title;
  final int unReadCount;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return isSelected?
      ActiveIcon(
        imagePath: activeIconPath,
        title: title,
        unReadCount: unReadCount,
      ) :
      InActiveIcon(
        imagePath: inActiveIconPath,
        title: title,
        unReadCount: unReadCount,
      );
  }
}
