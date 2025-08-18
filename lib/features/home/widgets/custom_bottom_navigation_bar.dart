import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:guitara_task/features/home/cubit/home_cubit.dart';

import '../../../core/services/constants.dart';

import 'custom_navigation_bar_item.dart';

class CustomBottomNavigationBar extends StatefulWidget {
  const CustomBottomNavigationBar({super.key});

  @override
  State<CustomBottomNavigationBar> createState() => _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar> {

  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 85.h,
      decoration: BoxDecoration(

      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: bottomNavigationBarItems.asMap().entries.map(
            (e){
              var index = e.key;
              var item = e.value;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                    context.read<HomeCubit>().changeNavigationBarIndex(index);
                  });
                },
                child: CustomNavigationBarItem(
                  activeIconPath: item.activeIconPath,
                  inActiveIconPath: item.inActiveIconPath,
                  title: item.title,
                  unReadCount: item.unReadCount,
                  isSelected: selectedIndex == index,

                ),
              );
            }
        ).toList() ,
      ),
    );
  }
}
