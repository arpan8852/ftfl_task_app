import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ftfl_task_app/presentation/bloc/userinfo/user_info_bloc.dart';
import 'package:ftfl_task_app/presentation/bloc/userinfohome/user_info_home_bloc.dart';
import 'package:ftfl_task_app/presentation/bloc/userinfohome/user_info_home_event.dart';
import 'package:ftfl_task_app/presentation/bloc/userinfohome/user_info_home_repository.dart';
import 'package:ftfl_task_app/presentation/screens/user_info_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => UserInfoBloc()),
        BlocProvider(
          create: (_) =>
              UserInfoHomeBloc(repository: UserInfoHomeRepository())
                ..add(UserInfoFetchEvent()),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: const UserInfoScreen(),
      ),
    );
  }
}
