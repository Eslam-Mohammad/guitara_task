import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding:  EdgeInsets.symmetric(horizontal: 15.sp),
      child: SearchBar(


        hintText: 'Ask Meta AI or Search',
        hintStyle: WidgetStatePropertyAll(TextStyle(
          fontFamily: 'Inter',
          fontSize: 17.sp,
          color: Color(0xFFb0b3b8),
        )),
        leading: Icon(Icons.search,
          color: Color(0xFFb0b3b8),
        ),
        padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 20.w)),

      ),
    );
  }
}
