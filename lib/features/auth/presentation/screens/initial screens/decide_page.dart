import 'package:chat_app/config/Di/injectors.dart';
import 'package:chat_app/core/constants/constant_shared_pref_keys.dart';
import 'package:chat_app/core/services/shared_preferences_service.dart';
import 'package:chat_app/features/auth/presentation/screens/initial%20screens/splash_screens.dart';
import 'package:flutter/material.dart';

class DecidePage extends StatefulWidget {
  const DecidePage({super.key});
  static const String pageName = 'decide_page';
  @override
  State<DecidePage> createState() => _DecidePageState();
}

class _DecidePageState extends State<DecidePage> {
  @override
  void initState() {
    super.initState();
    init();
  }

  void init() async {
    var sharedPref = getIt.get<SharedPreferencesService>();
    var condition = await sharedPref.getBool(
      SharedPreferencesKeys.splashPageKey,
    );
    if (mounted) {
      // if (condition) {
      //   Navigator.pushNamedAndRemoveUntil(
      //     context,
      //     IntroPage.pageName,
      //     (route) => false,
      //   );
      // } else {
      Navigator.pushNamedAndRemoveUntil(
        context,
        SplashScreen.pageName,
        (route) => false,
      );
      // }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
