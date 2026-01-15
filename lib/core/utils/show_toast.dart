import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void showToast(
  String title, {
  Color color = Colors.green,
  ToastGravity toastGravity = ToastGravity.TOP,
  int second = 2,
}) {
  Fluttertoast.showToast(
    msg: title,
    toastLength: Toast.LENGTH_SHORT,
    gravity: toastGravity,
    timeInSecForIosWeb: second,
    backgroundColor: color,
    textColor: Colors.white,
    fontSize: 16.0,
  );
}
