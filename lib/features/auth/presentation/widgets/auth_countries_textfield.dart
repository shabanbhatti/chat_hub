import 'package:flutter/material.dart';
import 'package:phone_form_field/phone_form_field.dart';

class AuthCountriesTextfield extends StatelessWidget {
  const AuthCountriesTextfield({
    super.key,
    required this.controller,
    required this.focusNode,
    this.validator,
    this.onSubmitted,
  });
  final PhoneController controller;
  final FocusNode focusNode;
  final String? Function(PhoneNumber?)? validator;
  final dynamic Function(PhoneNumber)? onSubmitted;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsGeometry.symmetric(horizontal: 10, vertical: 0),

      child: SizedBox(
        height: 100,
        child: Column(
          children: [
            const Row(
              children: [
                Text('Phone Number', style: TextStyle(color: Colors.black)),
              ],
            ),
            PhoneFormField(
              controller: controller,
              validator: PhoneValidator.compose([
                PhoneValidator.required(context),
                PhoneValidator.validMobile(context),
              ]),
              focusNode: focusNode,
              onSaved: (newValue) {
                print(newValue);
              },
              onSubmitted: onSubmitted,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: const InputDecoration(
                hint: Text('314 6371***', style: TextStyle(color: Colors.grey)),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  borderSide: BorderSide(color: Colors.red),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  borderSide: BorderSide(color: Colors.orange, width: 2),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
