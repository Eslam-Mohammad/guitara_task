import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/services/cache_helper.dart';
import '../../../core/services/constants.dart';

class MyCustomStatus extends StatelessWidget {
  const MyCustomStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.0),
      width: 90.0.w,
      height: 155.0.h,
      decoration: BoxDecoration(
        color: (CacheHelper.getData(key: isDarkModeKey) ?? true) ? Color(0xFF3e484f): Color(0xFFf2f3f5),
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 20.0,
                backgroundImage: AssetImage("assets/images/person.jpg"),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  radius: 10.0,
                  backgroundColor: Colors.green,
                  child: Icon(Icons.add, size: 15.0),
                ),
              ),
            ],
          ),
          Spacer(),
          Text("Add",
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text("status",style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),),
        ],
      ),
    );
  }
}
