
import 'package:guitara_task/features/home/widgets/custom_navigation_bar_item.dart';

import '../theme/app_assets.dart';

String isDarkModeKey = "isDarkMode";

List<CustomNavigationBarItem> bottomNavigationBarItems = [
  CustomNavigationBarItem(
    activeIconPath: Assets.chatActive,
    inActiveIconPath: Assets.chatInActive,
    title: "Chats",
    unReadCount: 0,
    isSelected: true,
  ),
  CustomNavigationBarItem(
    activeIconPath: Assets.updatesActive,
    inActiveIconPath: Assets.updatesInActive,
    title: "Updates",
    unReadCount: 0,
    isSelected: false,
  ),
  CustomNavigationBarItem(
    activeIconPath: Assets.commActive,
    inActiveIconPath: Assets.commInActive,
    title: "Communities",
    unReadCount: 4,
    isSelected: false,
  ),
  CustomNavigationBarItem(
    activeIconPath: Assets.callActive,
    inActiveIconPath: Assets.callInActive,
    title: "Calls",
    unReadCount: 1,
    isSelected: false,
  ),
];