import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/services/cache_helper.dart';
import '../../../core/services/constants.dart';
import '../../../core/theme/app_colors.dart';

class InActiveIcon extends StatelessWidget {
   InActiveIcon({super.key,required this.imagePath,required this.title, this.unReadCount = 0});
 final String imagePath;
 final String title;
 int unReadCount;

  @override
  Widget build(BuildContext context) {
   return Container(
     width: 85.w,
      height: 83.h,

     child:Column(
        mainAxisAlignment: MainAxisAlignment.center,

       children: [

         Stack(
            children: [
              //icon
              Container(
                width: 70.w,
                height: 40.h,
                child: Center(
                  child: SizedBox(
                    width: 30.w,
                    height: 30.h,

                    child: SvgPicture.asset(
                      colorFilter: ColorFilter.mode(
                        (CacheHelper.getData(key: isDarkModeKey) ??true   ) ? AppColors.primaryDark: AppColors.primaryLight,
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
           width: 85.w,
           child: Text(
             title,
             textAlign: TextAlign.center,
             style: TextStyle(
               color: (CacheHelper.getData(key: isDarkModeKey) ??true   ) ? AppColors.primaryDark: AppColors.primaryLight,
               fontSize: 15.sp,
               fontFamily: 'Inter',
               fontWeight: FontWeight.w400,
               letterSpacing: -0.5.sp,


             ),
           ),
         ),
       ],
     )

   );
  }
}
