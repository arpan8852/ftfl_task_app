class UserInfoState {
  final int selectedIndex;

  const UserInfoState({
    this.selectedIndex = 0,
  });

  UserInfoState copyWith({
    int? selectedIndex,
  }) {
    return UserInfoState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }
}