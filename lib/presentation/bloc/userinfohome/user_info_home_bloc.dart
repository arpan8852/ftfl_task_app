import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ftfl_task_app/presentation/bloc/userinfohome/user_info_home_event.dart';
import 'package:ftfl_task_app/presentation/bloc/userinfohome/user_info_home_repository.dart';
import 'package:ftfl_task_app/presentation/bloc/userinfohome/user_info_home_state.dart';
import 'package:ftfl_task_app/presentation/model/user_info_model.dart';

class UserInfoHomeBloc extends Bloc<UserInfoHomeEvent, UserInfoHomeState> {
  final UserInfoHomeRepository repository;

  UserInfoHomeBloc({required this.repository}) : super(UserInfoInitialState()) {
    on<UserInfoFetchEvent>(_userInfoFetchEvent);
    on<UserPageChangedEvent>(_userPageChangedEvent);
  }

  Future<void> _userInfoFetchEvent(
    UserInfoFetchEvent event,
    Emitter<UserInfoHomeState> emit,
  ) async {
    emit(UserInfoLoadingState());

    try {
      final List<UserInfoModel> usersInfo = await repository.getUserInfo();

      emit(UserInfoSuccessState(userInfoModel: usersInfo));
    } catch (e) {
      emit(UserInfoErrorState(errorMessage: e.toString()));
    }
  }

  void _userPageChangedEvent(
    UserPageChangedEvent event,
    Emitter<UserInfoHomeState> emit,
  ) {
    final currentState = state;

    if (currentState is UserInfoSuccessState) {
      emit(
        UserInfoSuccessState(
          userInfoModel: currentState.userInfoModel,
          currentIndex: event.index,
        ),
      );
    }
  }
}
