import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/services/cache_helper.dart';
import '../../../core/services/constants.dart';

class OtherPeopleStatus extends StatelessWidget {
  const OtherPeopleStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 10.0.w),
      padding: EdgeInsets.all(10.0),
      width: 90.0.w,
      height: 155.0.h,
      decoration: BoxDecoration(
        color: (CacheHelper.getData(key: isDarkModeKey) ?? true) ? Color(0xFF3e484f): Color(0xFFf2f3f5),
        borderRadius: BorderRadius.circular(20.0),
        image: DecorationImage(
          image: AssetImage("assets/images/test2.jpg"),
          fit: BoxFit.fill,
        ),

      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [

              CircleAvatar(
                radius: 23.0,
                backgroundColor: Colors.green,
                child:CircleAvatar(
                  radius: 20.0,
                  backgroundImage: AssetImage("assets/images/person2.jpg"),
                ) ,
              )



            ],
          ),
          Spacer(),
          Text("Ahmed",
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: Colors.white
            ),
          ),

        ],
      ),
    );
  }
}
