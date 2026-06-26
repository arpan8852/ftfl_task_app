import 'package:equatable/equatable.dart';

sealed class UserInfoHomeEvent extends Equatable {
    @override
  
  List<Object?> get props =>  [];
}

class UserInfoFetchEvent extends UserInfoHomeEvent {

}

class UserPageChangedEvent extends UserInfoHomeEvent {
  final int index;

  UserPageChangedEvent(this.index);

    @override
  
  List<Object?> get props =>  [index];
}
