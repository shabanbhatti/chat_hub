import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatSearchTextfieldWidget extends StatelessWidget {
  const ChatSearchTextfieldWidget({
    super.key,
    required this.controller,
    this.autoFocus = false,
    this.onChanged,
  });
  final TextEditingController controller;
  final bool autoFocus;
  final void Function(String)? onChanged;
  @override
  Widget build(BuildContext context) {
    return CupertinoTextField(
      autofocus: autoFocus,
      onChanged: onChanged ?? (v) {},
      controller: controller,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(10)),
        border: Border.all(color: Colors.grey, width: 0.5),
      ),
      prefix: Padding(
        padding: EdgeInsetsGeometry.only(left: 10),
        child: const Icon(CupertinoIcons.search, color: Colors.grey),
      ),
      placeholder: 'Search',
      placeholderStyle: TextStyle(
        color: Colors.grey,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
