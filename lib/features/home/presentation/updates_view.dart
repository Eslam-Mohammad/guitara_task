import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:guitara_task/features/home/cubit/home_cubit.dart';
import 'package:guitara_task/features/home/cubit/home_states.dart';
import '../../../core/services/cache_helper.dart';
import '../../../core/services/constants.dart';
import '../widgets/stories_section.dart';

class UpdatesView extends StatelessWidget {
  const UpdatesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10.h,),
                // Status title
                Text("Status",style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w500,
                ),),
                SizedBox(height: 15.h,),
                // Stories Section
                StoriesSection(),
                SizedBox(height: 20.h,),
                // Channels title
                Row(
                  children: [
                    Text("Channels",style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w500,
                    ),),
                    Spacer(),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 5.h),
                      decoration: BoxDecoration(
                        color: (CacheHelper.getData(key: isDarkModeKey) ?? true)?Color(0xFF23272b):Color(0xFFf5f4f2),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text("Explore",style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
            
                      ),),
                    )
                  ],
                ),
                SizedBox(height: 15.h,),
                // Channels list
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    radius: 30.r,
                    backgroundImage: AssetImage("assets/images/test1.png"),
                  ),
                  title: Text("Sport", style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  )),
                  subtitle: Text("Last message send from channel", style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey,
                  )),
                  trailing: Column(
                    children: [
                      Text("Yesterday", style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.green,
                      )),
                      SizedBox(height: 5.h,),
                      CircleAvatar(
                        radius: 12.r,
                        backgroundColor: Colors.green,
                        child: Center(
                          child: Text("35", style: TextStyle(
            
                            fontSize: 12.sp,
                          )),
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 10.h,),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    radius: 30.r,
                    backgroundImage: AssetImage("assets/images/test3.jpg"),
                  ),
                  title: Text("jobs", style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  )),
                  subtitle: Text("Last message send from channel", style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey,
                  )),
                  trailing: Column(
                    children: [
                      Text("Yesterday", style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.green,
                      )),
                      SizedBox(height: 5.h,),
                      CircleAvatar(
                        radius: 12.r,
                        backgroundColor: Colors.green,
                        child: Center(
                          child: Text("35", style: TextStyle(
            
                            fontSize: 12.sp,
                          )),
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 10.h,),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    radius: 30.r,
                    backgroundImage: AssetImage("assets/images/test1.png"),
                  ),
                  title: Text("Sport", style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  )),
                  subtitle: Text("Last message send from channel", style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey,
                  )),
                  trailing: Column(
                    children: [
                      Text("Yesterday", style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.green,
                      )),
                      SizedBox(height: 5.h,),
                      CircleAvatar(
                        radius: 12.r,
                        backgroundColor: Colors.green,
                        child: Center(
                          child: Text("35", style: TextStyle(
            
                            fontSize: 12.sp,
                          )),
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 10.h,),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    radius: 30.r,
                    backgroundImage: AssetImage("assets/images/test3.jpg"),
                  ),
                  title: Text("jobs", style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  )),
                  subtitle: Text("Last message send from channel", style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey,
                  )),
                  trailing: Column(
                    children: [
                      Text("Yesterday", style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.green,
                      )),
                      SizedBox(height: 5.h,),
                      CircleAvatar(
                        radius: 12.r,
                        backgroundColor: Colors.green,
                        child: Center(
                          child: Text("35", style: TextStyle(
            
                            fontSize: 12.sp,
                          )),
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 10.h,),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    radius: 30.r,
                    backgroundImage: AssetImage("assets/images/test1.png"),
                  ),
                  title: Text("Sport", style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  )),
                  subtitle: Text("Last message send from channel", style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey,
                  )),
                  trailing: Column(
                    children: [
                      Text("Yesterday", style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.green,
                      )),
                      SizedBox(height: 5.h,),
                      CircleAvatar(
                        radius: 12.r,
                        backgroundColor: Colors.green,
                        child: Center(
                          child: Text("35", style: TextStyle(
            
                            fontSize: 12.sp,
                          )),
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 10.h,),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    radius: 30.r,
                    backgroundImage: AssetImage("assets/images/test3.jpg"),
                  ),
                  title: Text("jobs", style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  )),
                  subtitle: Text("Last message send from channel", style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey,
                  )),
                  trailing: Column(
                    children: [
                      Text("Yesterday", style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.green,
                      )),
                      SizedBox(height: 5.h,),
                      CircleAvatar(
                        radius: 12.r,
                        backgroundColor: Colors.green,
                        child: Center(
                          child: Text("35", style: TextStyle(

                            fontSize: 12.sp,
                          )),
                        ),
                      )
                    ],
                  ),
                ),
            
            
            
              ],
            ),
          ),
        );
      },
    );
  }
}
