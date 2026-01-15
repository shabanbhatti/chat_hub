import 'package:chat_app/core/constants/constant_colors.dart';
import 'package:chat_app/core/constants/constant_texts.dart';
import 'package:chat_app/core/utils/show_toast.dart';
import 'package:chat_app/core/validators/email_validator.dart';
import 'package:chat_app/core/validators/password_validator.dart';
import 'package:chat_app/core/widgets/custom%20app%20btns/app_btn_widget.dart';
import 'package:chat_app/features/app/pages/home_page.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth%20bloc/auth_bloc.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth%20bloc/auth_event.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth%20bloc/auth_state.dart';
import 'package:chat_app/features/auth/presentation/screens/auth%20screens/forgot_password_page.dart';
import 'package:chat_app/features/auth/presentation/screens/auth%20screens/signup_page.dart';
import 'package:chat_app/features/auth/presentation/widgets/app_logo_widget.dart';
import 'package:chat_app/features/auth/presentation/widgets/auth_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  static const String pageName = 'login_page';
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode btnFocusNode = FocusNode();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is LoadingAuthState) {
          EasyLoading.show(
            status: 'Logging your account...',
            dismissOnTap: false,
          );
        }
        if (state is LoadedAuthState) {
          EasyLoading.dismiss();
        }
        if (state is LoadedLoggedAuthState) {
          Navigator.pushNamed(context, HomePage.pageName);
        }

        if (state is ErrorAuthState) {
          var error = state.error;
          EasyLoading.dismiss();
          showToast(error, color: Colors.red);
        }
      },
      child: Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Center(
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    _topWidget(),
                    const SizedBox(height: 10),
                    AuthTextfieldWidget(
                      prefixIcon: Icons.mail,
                      controller: emailController,
                      hint: 'example@gmail.com',
                      onFieldSubmitted: (value) {
                        FocusScope.of(context).requestFocus(passwordFocusNode);
                      },
                      title: 'Email',
                      validator: emailValidator,
                      focusNode: emailFocusNode,
                    ),
                    const SizedBox(height: 0),
                    AuthTextfieldWidget(
                      prefixIcon: Icons.lock,

                      controller: passwordController,
                      hint: 'Password',
                      validator: passwordValidator,
                      title: 'Password',
                      onFieldSubmitted: (value) {
                        FocusScope.of(context).requestFocus(btnFocusNode);
                      },
                      isObscure: true,
                      focusNode: passwordFocusNode,
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 12),
                      child: Row(
                        mainAxisAlignment: .end,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                ForgotPasswordPage.pageName,
                              );
                            },
                            child: const Text(
                              'Forgot password',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: appColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    AppBtnWidget(
                      verticalPadding: 10,
                      focusNode: btnFocusNode,
                      btnTitle: 'Login',
                      onTap: () {
                        var isValidate = formKey.currentState!.validate();
                        if (isValidate) {
                          context.read<AuthBloc>().add(
                            LoginAuthEvent(
                              email: emailController.text.trim(),
                              password: passwordController.text.trim(),
                            ),
                          );
                        }
                      },
                    ),
                    Row(
                      mainAxisAlignment: .center,
                      children: [
                        const Text("Don't have an account?"),
                        TextButton(
                          onPressed: () {
                            Navigator.of(
                              context,
                            ).pushNamed(SignupPage.pageName);
                          },
                          child: Text(
                            'Create account',
                            style: TextStyle(
                              color: appColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget _topWidget() {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      const SizedBox(height: 30),
      Hero(tag: 'intro_hero', child: const AppLogoWidget(radius: 150)),
      const SizedBox(height: 10),
      Text(
        appTitle,
        style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
      ),
    ],
  );
}
