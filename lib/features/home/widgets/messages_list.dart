import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_chat_bubble.dart';

class MessagesList extends StatelessWidget {
  const MessagesList({super.key});

  @override
  Widget build(BuildContext context) {
    return  Expanded(
      child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          decoration: BoxDecoration(

          ),
          child:SingleChildScrollView(
            child: Column(
              children: [
                CustomChatBubble(message: "عامل ايه", isMe: true),
                CustomChatBubble(message: "كويس", isMe: false),
                CustomChatBubble(message: "ايه الاخبار ؟", isMe: true),
                CustomChatBubble(message: "الحمد لله بخير انت ايه الدنيا", isMe: false),
                CustomChatBubble(message: "تمم", isMe: true),
                CustomChatBubble(message: "فينك", isMe: false),
              ],
            ),
          )
      ),
    );
  }
}
