import 'package:chat_app/core/constants/constant_colors.dart';
import 'package:flutter/cupertino.dart';

class NoDataFoundWidget extends StatelessWidget {
  const NoDataFoundWidget({super.key, required this.icon, required this.title});
  final IconData icon;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .center,
      children: [
        Icon(icon, color: appColor),
        Padding(
          padding: const EdgeInsetsGeometry.symmetric(horizontal: 10),
          child: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
