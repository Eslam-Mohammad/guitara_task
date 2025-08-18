import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'my_custom_status.dart';
import 'other_people_status.dart';

class StoriesSection extends StatelessWidget {
  const StoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return  SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(

        children: [
          MyCustomStatus(),
          SizedBox(width: 10.w,),

          Row(
            children: List.generate(7, (index)=>OtherPeopleStatus()),
          )

        ],
      ),
    );
  }
}
