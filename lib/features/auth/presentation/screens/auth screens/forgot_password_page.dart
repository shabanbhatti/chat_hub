import 'package:chat_app/core/utils/show_toast.dart';
import 'package:chat_app/core/validators/email_validator.dart';
import 'package:chat_app/core/widgets/custom%20app%20btns/app_btn_widget.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth%20bloc/auth_bloc.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth%20bloc/auth_event.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth%20bloc/auth_state.dart';
import 'package:chat_app/features/auth/presentation/widgets/auth_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});
  static const String pageName = 'forgot_password';
  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final TextEditingController emailController = TextEditingController();
  final FocusNode focusNode = FocusNode();
  final FocusNode btnFocusNode = FocusNode();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is LoadingAuthState) {
          EasyLoading.show(status: 'Forgot password...', dismissOnTap: false);
        }
        if (state is LoadedAuthState) {
          EasyLoading.dismiss();
        }
        if (state is LoadedForgotPasswordAuthState) {
          showToast(
            'Link has sent to your email, Please forgot your password',
            second: 10,
          );
        }

        if (state is ErrorAuthState) {
          var error = state.error;
          EasyLoading.dismiss();
          showToast(error, color: Colors.red);
        }
      },
      child: Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      Text(
                        'Forgot Password',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                AuthTextfieldWidget(
                  controller: emailController,
                  hint: 'example@gmail.com',
                  focusNode: focusNode,
                  title: 'Email',
                  onFieldSubmitted: (value) {},
                  prefixIcon: Icons.email,
                  validator: emailValidator,
                ),

                AppBtnWidget(
                  focusNode: btnFocusNode,
                  btnTitle: 'Forgot password',
                  onTap: () {
                    var validate = formKey.currentState!.validate();
                    if (validate) {
                      context.read<AuthBloc>().add(
                        ForgotPasswordAuthEvent(
                          email: emailController.text.trim(),
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
