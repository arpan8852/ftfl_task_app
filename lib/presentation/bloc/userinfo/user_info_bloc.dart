import 'package:flutter_bloc/flutter_bloc.dart';
import 'user_info_event.dart';
import 'user_info_state.dart';

class UserInfoBloc extends Bloc<UserInfoEvent, UserInfoState> {
  UserInfoBloc() : super(const UserInfoState()) {
    on<ChangeBottomNavIndex>((event, emit) {
      emit(
        state.copyWith(
          selectedIndex: event.index,
        ),
      );
    });
  }
}