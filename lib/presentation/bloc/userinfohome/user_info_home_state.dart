import 'package:equatable/equatable.dart';
import 'package:ftfl_task_app/presentation/model/user_info_model.dart';

sealed class UserInfoHomeState extends Equatable {
  @override
  List<Object?> get props => [];
}

class UserInfoInitialState extends UserInfoHomeState {}

class UserInfoLoadingState extends UserInfoHomeState {}

class UserInfoSuccessState extends UserInfoHomeState {
  final List<UserInfoModel> userInfoModel;
   final int currentIndex;

  UserInfoSuccessState({required this.userInfoModel,  this.currentIndex = 0,});
  @override
  List<Object?> get props => [userInfoModel];
}

class UserInfoErrorState extends UserInfoHomeState {
  final String errorMessage;

  UserInfoErrorState({required this.errorMessage});
  @override
  List<Object?> get props => [errorMessage];
}
