import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:guitara_task/core/services/cache_helper.dart';
import 'package:guitara_task/core/services/constants.dart';

class CustomChatBubble extends StatelessWidget {
  const CustomChatBubble({
    super.key,
    required this.message,
    required this.isMe,
  });

  final String message;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: InkWell(

        child: Container(
          padding:  EdgeInsets.all(10.w),
          margin:  EdgeInsets.symmetric(vertical: 5.sp, horizontal: 10.sp),
          decoration: BoxDecoration(
            color: isMe ?
            (CacheHelper.getData(key:isDarkModeKey)??true)  ?  Color(0xff134d37) : Color(0xffd7fcd2) :
            (CacheHelper.getData(key:isDarkModeKey)??true)  ? Color(0xff1e2629): Color(0xffeeeeee),
            borderRadius: BorderRadius.only(
              topLeft:  isMe ?  Radius.circular(15.r) : Radius.zero,
              topRight: isMe ? Radius.zero :  Radius.circular(15.r),
              bottomLeft: Radius.circular(15.r),
              bottomRight: Radius.circular(15.r)
            ),
          ),
          child: Column(
            crossAxisAlignment: isMe
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.start,
            children: [
              Text(
                message,

              ),
               SizedBox(height: 5.h),
              Text(
                "10:30 am", // Placeholder for timestamp
                style: TextStyle(

                    fontSize: 12.sp),

              ),
            ],
          ),
        ),
      ),
    );
  }
}