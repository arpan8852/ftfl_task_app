import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ftfl_task_app/presentation/bloc/userinfohome/user_info_home_bloc.dart';
import 'package:ftfl_task_app/presentation/bloc/userinfohome/user_info_home_event.dart';
import 'package:ftfl_task_app/presentation/bloc/userinfohome/user_info_home_state.dart';
import 'package:ftfl_task_app/presentation/widgets/custom_basic_detail_card.dart';
import 'package:ftfl_task_app/presentation/widgets/custom_usercard.dart';

class UserInfoHomeScreen extends StatefulWidget {
  const UserInfoHomeScreen({super.key});

  @override
  State<UserInfoHomeScreen> createState() => _UserInfoHomeScreenState();
}

class _UserInfoHomeScreenState extends State<UserInfoHomeScreen> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.9);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<UserInfoHomeBloc, UserInfoHomeState>(
        builder: (context, state) {
          if (state is UserInfoLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is UserInfoSuccessState) {
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Container(height: 60, color: Colors.grey.shade300),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * .8,
                    child: PageView.builder(
                      onPageChanged: (index) {
                        context.read<UserInfoHomeBloc>().add(
                          UserPageChangedEvent(index),
                        );
                      },
                      

                      controller: _pageController,

                      scrollDirection: Axis.horizontal,
                      itemCount: state.userInfoModel.length,
                      itemBuilder: (context, index) {
                        final userdata = state.userInfoModel[index];

                        return CustomUsercard(userInfoModel: userdata);
                      },
                    ),
                  ),
                ),
                SliverList(
                  delegate: SliverChildListDelegate([
                    SizedBox(height: 10),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      child: Wrap(
                        spacing: 8,
                        children: const [
                          Chip(label: Text("92% Match")),
                          Chip(label: Text("98% Trust")),
                          Chip(label: Text("~5m Reply")),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "ABOUT",
                            style: TextStyle(
                              color: Colors.pink,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 12),
                          Text(
                            "Building products by day, planning my next trek by night. Looking for someone equally driven and equally curious.",
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    CustomBasicDetailCard(
                      user: state.userInfoModel[state.currentIndex],
                    ),

                    const SizedBox(height: 100),
                  ]),
                ),
              ],
            );
          }
          if (state is UserInfoErrorState) {
            return Center(child: Text(state.errorMessage));
          }
          return const SizedBox();
        },
      ),
    );
  }
}
