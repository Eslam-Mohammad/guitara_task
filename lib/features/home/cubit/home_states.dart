
class HomeStates {}

class HomeInitialState extends HomeStates {}

class NavigationBarIndexChanged extends HomeStates {
  final int index;

  NavigationBarIndexChanged(this.index);
}

class ChangeThemeState extends HomeStates {}