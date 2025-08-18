import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:guitara_task/core/routes/app_routes.dart';
import 'package:guitara_task/features/home/cubit/home_cubit.dart';
import 'package:guitara_task/features/home/cubit/home_states.dart';

import '../../../core/services/cache_helper.dart';
import '../../../core/services/constants.dart';
import '../../../core/theme/app_colors.dart';
import 'custom_filter_pills.dart';
import 'custom_search_bar.dart';

class ChatsListBody extends StatelessWidget {
  const ChatsListBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
  listener: (context, state) {
    // TODO: implement listener
  },
  builder: (context, state) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 10.h,),
          // Search Bar
          CustomSearchBar(),
          SizedBox(height: 20.h,),
          // Filter Pills
          CustomFilterPills(),
          SizedBox(height: 20.h,),
          
          // Chats List
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: 10, // Replace with your actual chat count
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  GoRouter.of(context).push(chatRoute);
                },
                child: ListTile(
                  leading: CircleAvatar(

                    backgroundColor: Colors.grey[300],
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/person.jpg', // Replace with your actual image URL
                        fit: BoxFit.cover,

                      ),
                    ),
                  ),
                  title: Text('abdo ahmed', style: TextStyle(fontFamily: 'Inter' )),
                  subtitle: Text('Last message from Chat $index', style: TextStyle(fontFamily: 'Inter',color: AppColors.secondaryBoth)),
                  trailing: Text('10:00 AM', style: TextStyle(fontFamily: 'Inter',color: AppColors.secondaryBoth)),
                ),
              );
            },
          ),
        ],
      ),
    );
  },
);
  }
}
