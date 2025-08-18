import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/services/cache_helper.dart';
import '../../../core/services/constants.dart';
import '../../../core/theme/app_colors.dart';
import '../cubit/home_cubit.dart';

class CustomPopMenu extends StatelessWidget {
  const CustomPopMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return  PopupMenuButton(
        position: PopupMenuPosition.under,
        color: (CacheHelper.getData(key: isDarkModeKey) ?? true)
            ? AppColors.backgroundDark
            : AppColors.backgroundLight,
        itemBuilder: (context) =>
        [
          PopupMenuItem(
            onTap: () {
              CacheHelper.saveData(
                  key: isDarkModeKey,
                  value: !(CacheHelper.getData(key: isDarkModeKey) ?? true));

              context.read<HomeCubit>().changeTheme();

            },
            value: 'new_chat',
            child:(CacheHelper.getData(key: isDarkModeKey) ??true   ) ?  Text('Light Mode',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,

              ),): Text('Dark Mode',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,

              ),
            ),
          ),
          PopupMenuItem(
            value: 'new_chat',
            child: Text('New Chat',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,

              ),
            ),
          ),
          PopupMenuItem(
            value: 'new_group',
            child: Text('New Group',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,

              ),
            ),
          ),
          PopupMenuItem(
            value: 'linked_devices',
            child: Text('Linked Devices',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,

              ),
            ),
          ),
          PopupMenuItem(
            value: 'settings',
            child: Text('Settings',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,

              ),
            ),
          ),
          PopupMenuItem(
            value: 'starred_messages',
            child: Text('Starred Messages',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,

              ),
            ),
          ),
          PopupMenuItem(
            value: 'payments',
            child: Text('Payments',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,

              ),
            ),
          ),
          PopupMenuItem(
            value: 'settings',
            child: Text('Settings',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,

              ),
            ),
          ),
        ]);
  }
}
