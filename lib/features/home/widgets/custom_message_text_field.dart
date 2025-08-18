import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/services/cache_helper.dart';
import '../../../core/services/constants.dart';

class CustomMessageTextField extends StatefulWidget {
   CustomMessageTextField({super.key});

  @override
  State<CustomMessageTextField> createState() => _CustomMessageTextFieldState();
}

class _CustomMessageTextFieldState extends State<CustomMessageTextField> {
  final TextEditingController messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: EdgeInsets.all(3.w),
      height: 60.h,
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: (text) {
                setState(() {}); // Update the UI when text changes
              },
              controller: messageController,
              decoration: InputDecoration(
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.attach_file, size: 26.sp),
                      onPressed: () {
                        // Handle attachment action
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.camera_alt_outlined, size: 26.sp),
                      onPressed: () {
                        // Handle camera action
                      },
                    ),
                  ],
                ),


                prefixIcon: Icon(Icons.emoji_emotions_outlined, size: 26.sp),
                fillColor: CacheHelper.getData(key: isDarkModeKey) ?? true
                    ? Color(0xFF1e2629)
                    : Color(0xFFffffff),
                hintText: 'Message',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,

                contentPadding: EdgeInsets.symmetric(horizontal: 8.w),
                hintStyle: TextStyle(
                  fontSize: 18.sp,
                  color: Colors.grey,

                ),
              ),
            ),
          ),
          SizedBox(width: 5.w),
          CircleAvatar(
            radius: 30.r,
            backgroundColor: CacheHelper.getData(key: isDarkModeKey) ?? true
                ? Color(0xFF21bf63)
                : Color(0xFF1dab62),
            child: IconButton(

              icon:messageController.text.isEmpty? Icon(Icons.mic_rounded, size: 26.sp):Icon(Icons.send, size: 26.sp),
              onPressed: () {
                // Handle send message action
              },
            ),
          ),
        ],
      ),
    );
  }
}
