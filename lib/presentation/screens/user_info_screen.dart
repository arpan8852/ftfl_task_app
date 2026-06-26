import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ftfl_task_app/presentation/bloc/userinfo/user_info_bloc.dart';
import 'package:ftfl_task_app/presentation/bloc/userinfo/user_info_event.dart';
import 'package:ftfl_task_app/presentation/bloc/userinfo/user_info_state.dart'; 
import 'package:ftfl_task_app/presentation/screens/user_info_admirers_screen.dart';
import 'package:ftfl_task_app/presentation/screens/user_info_chat_screen.dart';
import 'package:ftfl_task_app/presentation/screens/user_info_datenow_screen.dart';
import 'package:ftfl_task_app/presentation/screens/user_info_event_screen.dart';
import 'package:ftfl_task_app/presentation/screens/user_info_home_screen.dart';

class UserInfoScreen extends StatelessWidget {
  const UserInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screens = [
      const UserInfoHomeScreen(),
      const UserInfoDatenowScreen(),
      const UserInfoAdmirersScreen(),
      const UserInfoChatScreen(),
      const UserInfoEventScreen(),
    ];

    return BlocBuilder<UserInfoBloc, UserInfoState>(
      builder: (context, state) {
        return Scaffold(
          body: screens[state.selectedIndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: state.selectedIndex,
            type: BottomNavigationBarType.fixed,
            onTap: (index) {
              context.read<UserInfoBloc>().add(ChangeBottomNavIndex(index));
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.play_circle_outline),
                label: 'Date Now',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.favorite_border),
                label: 'Admirers',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.chat_bubble_outline),
                label: 'Chat',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.event_outlined),
                label: 'Events',
              ),
            ],
          ),
        );
      },
    );
  }
}
