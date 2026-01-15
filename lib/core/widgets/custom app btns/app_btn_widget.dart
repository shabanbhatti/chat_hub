import 'package:chat_app/core/constants/constant_colors.dart';
import 'package:flutter/material.dart';

class AppBtnWidget extends StatelessWidget {
  const AppBtnWidget({
    super.key,
    required this.btnTitle,
    required this.onTap,
    this.verticalPadding = 10,
    this.horizontalPadding = 10,
    this.btnHeight = 50,
    this.focusNode,
  });
  final String btnTitle;
  final void Function() onTap;
  final double verticalPadding;
  final double horizontalPadding;
  final double btnHeight;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      child: InkWell(
        hoverColor: Colors.transparent,
        focusColor: Colors.transparent,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        focusNode: focusNode ?? FocusNode(),
        onTap: onTap,
        child: Container(
          height: btnHeight,
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Colors.orange,
            gradient: LinearGradient(
              colors: [appColor, Color.fromARGB(255, 255, 196, 18)],
            ),
            borderRadius: BorderRadius.all(Radius.circular(15)),
          ),
          alignment: Alignment.center,
          child: Text(
            btnTitle,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
