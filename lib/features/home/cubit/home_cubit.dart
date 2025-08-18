
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../presentation/updates_view.dart';
import '../widgets/chats_list_body.dart';
import 'home_states.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInitialState());



  int currentIndex = 0;

  List<Widget> screens = [
    const ChatsListBody(),
    const UpdatesView(),

  ];

  List<String> titles = [
    'WhatsApp',
    'Updates',
  ];

  List<IconButton> actions = [
    IconButton(
      icon: const Icon(Icons.camera_alt_outlined),
      onPressed: () async {
        final ImagePicker picker = ImagePicker();
        // Pick an image.
        final XFile? image = await picker.pickImage(
            source: ImageSource.gallery);
      },
    ),
    IconButton(
      icon: const Icon(Icons.search),
      onPressed: () {

      },
    ),
  ];

  void changeNavigationBarIndex(int index) {
    currentIndex = index;
    emit(NavigationBarIndexChanged(currentIndex));
  }


  void changeTheme() {
    emit(ChangeThemeState());
  }
}