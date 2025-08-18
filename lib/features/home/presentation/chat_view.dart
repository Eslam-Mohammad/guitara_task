import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_message_text_field.dart';
import '../widgets/messages_list.dart';

class ChatView extends StatelessWidget {
   ChatView({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       title: Row(
         children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/images/person.jpg'),
            ),
            SizedBox(width: 10),
            Text('abdo ahmed', style: TextStyle(fontSize: 18)),
         ],
       ),
        leadingWidth: 25.w,
        actions: [
          IconButton(
            icon: Icon(Icons.videocam_outlined, size: 24),
            onPressed: () {
              // Handle video call action
            },
          ),
          IconButton(
            icon: Icon(Icons.call_outlined, size: 24),
            onPressed: () {
              // Handle call action
            },
          ),
          IconButton(
            icon: Icon(Icons.more_vert, size: 24),
            onPressed: () {

            },
          ),
        ],
      ),
      body: Column(
        children: [
          // chat messages area
          MessagesList(),
          // message input text field
          CustomMessageTextField()
        ],
      ),
    );
  }
}
