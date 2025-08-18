import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/services/cache_helper.dart';
import '../../../core/services/constants.dart';
import '../../../core/theme/app_colors.dart';

class ActiveIcon extends StatelessWidget {
   ActiveIcon({super.key,
    required this.imagePath,
    required this.title,
    this.unReadCount = 0,});
  final String imagePath;
  final String title;
  int unReadCount;
  @override
  Widget build(BuildContext context) {
    return Container(
        width: 80.w,
        height: 83.h,

        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Stack(
              children: [
                //icon
               AnimatedContainer(
               duration: const Duration(milliseconds: 1000),
               curve: Curves.easeInOut,
               width: 70.w,
               height: 40.h,
               decoration: ShapeDecoration(
                 color: (CacheHelper.getData(key: isDarkModeKey) ??true   ) ? Color(0xFF103629): AppColors.activeColorLight  /* Surface-S-Button */,
                 shape: RoundedRectangleBorder(
                   borderRadius: BorderRadius.circular(999),
                 ),
               ),
               child: Center(
                 child: SizedBox(
                   width: 30.w,
                   height: 30.h,
                   child: SvgPicture.asset(
                     colorFilter: ColorFilter.mode(
                       (CacheHelper.getData(key: isDarkModeKey) ?? true) ? AppColors.primaryDark : AppColors.primaryLight,
                       BlendMode.srcIn,
                     ),
                     imagePath,
                     fit: BoxFit.cover,
                   ),
                 ),
               ),
             ),
                //unread count
                if(unReadCount > 0)
                  Positioned(
                    right: 8.w,
                    top: 0,
                    child: CircleAvatar(
                      radius: 10.r,
                      backgroundColor: AppColors.greenSpecial,
                      child: Text(
                        unReadCount.toString(),
                        style: TextStyle(
                          fontSize: 10.sp,

                        ),
                      ),
                    ),
                  )
              ],
            ),

            SizedBox(height: 5.h,),
            //title
            SizedBox(
              width: 80.w,
              child: Text(
                overflow: TextOverflow.ellipsis,
                title,
                textAlign: TextAlign.center,
                style: TextStyle(

                  fontSize: 16.sp,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,

                ),
              ),
            ),
          ],
        )

    );
  }
}
