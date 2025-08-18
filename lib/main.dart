import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:guitara_task/core/services/cache_helper.dart';
import 'package:guitara_task/core/services/constants.dart';
import 'package:guitara_task/features/home/cubit/home_cubit.dart';
import 'package:guitara_task/features/home/cubit/home_states.dart';

import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(412, 915),
        builder: (_, child) {
          return BlocProvider(
            create: (context) => HomeCubit(),
            child: BlocConsumer<HomeCubit, HomeStates>(
              listener: (context, state) {},
              builder: (context, state) {
                return MaterialApp.router(
                  debugShowCheckedModeBanner: false,
                  routerConfig: router,
                  theme: (CacheHelper.getData(key: isDarkModeKey) ?? true)
                      ? AppTheme.darkTheme
                      : AppTheme.lightTheme,
                  themeAnimationCurve: Curves.easeInOut,
                  themeAnimationDuration: const Duration(milliseconds: 200),
                );
              },
            ),
          );
        }
    );
  }
}

