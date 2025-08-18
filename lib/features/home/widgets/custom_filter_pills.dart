import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/services/cache_helper.dart';
import '../../../core/services/constants.dart';
import '../../../core/theme/app_colors.dart';

class CustomFilterPills extends StatelessWidget {
  const CustomFilterPills({super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding:  EdgeInsets.symmetric(horizontal: 15.sp),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
            decoration: ShapeDecoration(
              color: (CacheHelper.getData(key: isDarkModeKey) ?? true) ? Color(0xFF103529) : AppColors.activeColorLight/* Surface-Pill-Selected */,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 5,
              children: [
                Text(
                  'All',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: (CacheHelper.getData(key: isDarkModeKey) ?? true) ? Color(0xFFD9FDD3) : Colors.grey /* Text-icons-Primary */,
                    fontSize: 14,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w500,

                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10.w,),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
            decoration: ShapeDecoration(
              color: (CacheHelper.getData(key: isDarkModeKey) ?? true) ? Color(0xFF0b1014): AppColors.backgroundLight /* Surface-Pill-Selected */,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
                side: BorderSide(
                  color: const Color(0xFF84888c) /* Text-icons-Subtitle */,
                  width: 0.5,
                ),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 5,
              children: [
                Text(
                  'Unread',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: const Color(0xFF84888c) /* Text-icons-Subtitle */,
                    fontSize: 14,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w500,

                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10.w,),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
            decoration: ShapeDecoration(
              color:(CacheHelper.getData(key: isDarkModeKey) ?? true) ? Color(0xFF0b1014): AppColors.backgroundLight  ,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
                side: BorderSide(
                  color: const Color(0xFF84888c) /* Text-icons-Subtitle */,
                  width: 0.5,
                ),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 5,
              children: [
                Text(
                  'Favorites',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: const Color(0xFF84888c) /* Text-icons-Subtitle */,
                    fontSize: 14,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w500,

                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10.w,),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
            decoration: ShapeDecoration(
              color: (CacheHelper.getData(key: isDarkModeKey) ?? true) ? Color(0xFF0b1014): AppColors.backgroundLight  ,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
                side: BorderSide(
                  color: const Color(0xFF84888c) /* Text-icons-Subtitle */,
                  width: 0.5,
                ),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 5,
              children: [
                Text(
                  'Groups',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: const Color(0xFF84888c) /* Text-icons-Subtitle */,
                    fontSize: 14,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w500,

                  ),
                ),
              ],
            ),
          ),

        ],
      ),
    );
  }
}
