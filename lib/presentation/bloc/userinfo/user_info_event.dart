sealed class UserInfoEvent {}

class ChangeBottomNavIndex extends UserInfoEvent {
  final int index;

  ChangeBottomNavIndex(this.index);
}