import 'package:chat_app/core/constants/constant_colors.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat%20bloc/chat_bloc.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat%20bloc/chat_event.dart';
import 'package:chat_app/features/chat/presentation/screens/chat_page.dart';
import 'package:chat_app/features/friends/presentation/screens/friends_page.dart';
import 'package:crystal_navigation_bar/crystal_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  static const String pageName = '/home_page';

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<ChatBloc>().add(GetUserDataEvent());
  }

  ValueNotifier<int> currentIndex = ValueNotifier(0);
  final List<Widget> pages = const [
    ChatPage(),
    FriendsPage(),
    Center(child: Text('Notifications Page')),
    Center(child: Text('Settings Page')),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: ValueListenableBuilder(
        valueListenable: currentIndex,
        builder: (context, value, child) {
          return CrystalNavigationBar(
            selectedItemColor: appColor,
            backgroundColor: Colors.white,
            outlineBorderColor: Colors.black,
            boxShadow: const [
              BoxShadow(
                blurRadius: 7,
                spreadRadius: 1,

                offset: Offset(0, 5),
                color: Color.fromARGB(255, 180, 180, 180),
              ),
            ],
            currentIndex: value,
            onTap: (index) {
              currentIndex.value = index;
            },
            items: [
              CrystalNavigationBarItem(
                icon: CupertinoIcons.chat_bubble_fill,
                unselectedIcon: CupertinoIcons.chat_bubble,
              ),
              CrystalNavigationBarItem(
                icon: CupertinoIcons.person_2_fill,
                unselectedIcon: CupertinoIcons.person_2,
              ),
              CrystalNavigationBarItem(
                icon: CupertinoIcons.bell_fill,
                unselectedIcon: CupertinoIcons.bell,
              ),
              CrystalNavigationBarItem(
                icon: CupertinoIcons.person_fill,
                unselectedIcon: CupertinoIcons.person,
              ),
            ],
          );
        },
      ),
      body: Center(
        child: ValueListenableBuilder(
          valueListenable: currentIndex,
          builder: (context, value, child) {
            return pages[value];
          },
        ),
      ),
    );
  }
}
