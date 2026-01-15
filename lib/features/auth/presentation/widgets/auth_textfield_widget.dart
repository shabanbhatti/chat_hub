import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AuthTextfieldWidget extends StatefulWidget {
  AuthTextfieldWidget({
    super.key,
    required this.controller,
    required this.hint,
    this.isObscure = false,
    this.validator,
    required this.focusNode,
    required this.title,
    required this.onFieldSubmitted,
    required this.prefixIcon,
    this.onChanged,
    this.readOnly = false,
  });
  final TextEditingController controller;
  final String hint;
  bool isObscure;
  final void Function(String)? onFieldSubmitted;
  final String title;
  final IconData prefixIcon;
  final FocusNode focusNode;
  final String? Function(String?)? validator;
  final bool readOnly;
  final void Function(String)? onChanged;

  @override
  State<AuthTextfieldWidget> createState() => _AuthTextfieldWidgetState();
}

class _AuthTextfieldWidgetState extends State<AuthTextfieldWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsGeometry.symmetric(horizontal: 10, vertical: 0),
      child: SizedBox(
        height: 100,
        child: Column(
          children: [
            Row(
              children: [
                Text(widget.title, style: const TextStyle(color: Colors.black)),
              ],
            ),

            TextFormField(
              readOnly: widget.readOnly,
              onChanged: widget.onChanged ?? (v) {},
              obscureText: widget.isObscure,
              controller: widget.controller,
              focusNode: widget.focusNode,
              onFieldSubmitted: widget.onFieldSubmitted,

              decoration: InputDecoration(
                prefixIcon: Icon(widget.prefixIcon),
                suffixIcon:
                    (widget.title == 'Password' ||
                        widget.title == 'Confirm Password')
                    ? IconButton(
                        onPressed: () {
                          setState(() {
                            widget.isObscure = !widget.isObscure;
                          });
                        },
                        icon: const Icon(CupertinoIcons.eye),
                      )
                    : const SizedBox(),
                enabledBorder: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                ),
                errorBorder: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  borderSide: BorderSide(color: Colors.red),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  borderSide: BorderSide(color: Colors.orange, width: 2),
                ),
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                ),
                hint: Text(
                  widget.hint,
                  style: const TextStyle(color: Colors.grey),
                ),
              ),
              validator: widget.validator,
            ),
          ],
        ),
      ),
    );
  }
}
