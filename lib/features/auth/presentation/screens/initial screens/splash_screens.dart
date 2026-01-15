import 'dart:developer';

import 'package:chat_app/config/Di/injectors.dart';
import 'package:chat_app/core/constants/constant_logo.dart';
import 'package:chat_app/core/constants/constant_shared_pref_keys.dart';
import 'package:chat_app/core/services/shared_preferences_service.dart';
import 'package:chat_app/features/auth/presentation/screens/initial%20screens/intro_page.dart';
import 'package:concentric_transition/concentric_transition.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const String pageName = 'splash_page';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final PageController _pageController = PageController();
  final List<Map<String, dynamic>> pages = const [
    {
      'color': Colors.red,
      'title': 'Welcome to ChatHub',
      'subtitle': 'Connect with friends and people around the world instantly!',
      'image': appLogo,
    },
    {
      'color': Colors.blue,
      'title': 'Make New Friends',
      'subtitle': 'Find people with similar interests and start chatting.',
      'image': friendsLogo,
    },
    {
      'color': Colors.green,
      'title': 'Start Chatting',
      'subtitle':
          'Send messages, share images, and enjoy conversations anytime.',
      'image': startChatLogo,
    },
  ];

  void _onNext(int index) {
    try {
      if (mounted) {
        if (index < pages.length - 1) {
          _pageController.nextPage(
            duration: Duration(milliseconds: 500),
            curve: Curves.ease,
          );
        } else {
          var sharedPref = getIt.get<SharedPreferencesService>();
          sharedPref.setBool(SharedPreferencesKeys.splashPageKey, true);
          Navigator.of(context).pushNamed(IntroPage.pageName);
        }
      }
    } catch (e) {
      log(e.toString());
    }
  }

  ValueNotifier<int> pageIndex = ValueNotifier(1);
  @override
  void dispose() {
    try {
      _pageController.dispose();
      pageIndex.dispose();
    } catch (e) {
      log(e.toString());
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ConcentricPageView(
        pageController: _pageController,
        colors: pages.map((e) => e['color'] as Color).toList(),
        itemCount: pages.length,
        physics: const BouncingScrollPhysics(),
        radius: 50,

        nextButtonBuilder: (context) {
          return TextButton(
            onPressed: () {
              _onNext(pageIndex.value);
            },
            child: ValueListenableBuilder(
              valueListenable: pageIndex,
              builder: (context, value, child) => Text(
                (value != 2) ? 'Next' : 'Get Started',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,

                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
        onChange: (page) {
          pageIndex.value = page;
        },

        itemBuilder: (int index) {
          final page = pages[index];
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 150,
                  width: 150,
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                  ),
                  child: Image.asset(page['image'], fit: BoxFit.fill),
                ),
                const SizedBox(height: 50),
                Text(
                  page['title'],
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  page['subtitle'],
                  style: const TextStyle(fontSize: 15, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
