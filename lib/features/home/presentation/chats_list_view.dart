import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:guitara_task/core/theme/app_colors.dart';


import '../../../core/services/cache_helper.dart';
import '../../../core/services/constants.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_states.dart';
import '../widgets/custom_bottom_navigation_bar.dart';
import '../widgets/custom_pop_menu.dart';

class ChatsListView extends StatelessWidget {
  const ChatsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
  listener: (context, state) {
    // TODO: implement listener
  },
  builder: (context, state) {
    return Scaffold(
      appBar: AppBar(
        title:  Text(context.read<HomeCubit>().titles[context.read<HomeCubit>().currentIndex],
          style: context.read<HomeCubit>().currentIndex ==0 ? TextStyle(
            color: (CacheHelper.getData(key: isDarkModeKey) ?? true) ? null: Colors.green,
            fontFamily: 'Inter',
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ) : TextStyle(

            fontFamily: 'Inter',
            fontSize: 22,
            fontWeight: FontWeight.w400,
          ) ,
        ),
        actions: [
          context.read<HomeCubit>().actions[context.read<HomeCubit>().currentIndex],
          CustomPopMenu(),
        ],

      ),

      body: context.read<HomeCubit>().screens[context.read<HomeCubit>().currentIndex],
      bottomNavigationBar: CustomBottomNavigationBar(),
      floatingActionButton: (context.read<HomeCubit>().currentIndex == 0)
          ? FloatingActionButton(
        backgroundColor: (CacheHelper.getData(key: isDarkModeKey) ?? true)? Color(0xff21bf63): Color(0xff1dab62),
              onPressed: () {

              },
              child: const Icon(Icons.chat),
            )
          :FloatingActionButton(
        backgroundColor: (CacheHelper.getData(key: isDarkModeKey) ?? true)? Color(0xff21bf63): Color(0xff1dab62),
        onPressed: () {

        },
        child: const Icon(Icons.photo_camera_outlined),
      ) ,
    );
  },
);
  }
}
