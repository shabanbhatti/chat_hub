import 'package:chat_app/core/constants/constant_logo.dart';
import 'package:flutter/material.dart';

class AppLogoWidget extends StatelessWidget {
  const AppLogoWidget({super.key, required this.radius});
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: radius,
      width: radius,
      color: Colors.transparent,
      child: Image.asset(appLogo),
    );
  }
}
