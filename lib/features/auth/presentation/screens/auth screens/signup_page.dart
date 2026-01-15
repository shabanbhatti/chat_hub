import 'package:chat_app/core/shared%20domain/entity/user_entity.dart';
import 'package:chat_app/core/utils/get_username_from_email_method.dart';
import 'package:chat_app/core/utils/show_toast.dart';
import 'package:chat_app/core/validators/confirm_password_validator.dart';
import 'package:chat_app/core/validators/email_validator.dart';
import 'package:chat_app/core/validators/name_validation.dart';
import 'package:chat_app/core/validators/password_validator.dart';
import 'package:chat_app/core/widgets/custom%20app%20btns/app_btn_widget.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth%20bloc/auth_bloc.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth%20bloc/auth_event.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth%20bloc/auth_state.dart';
import 'package:chat_app/features/auth/presentation/widgets/auth_countries_textfield.dart';
import 'package:chat_app/features/auth/presentation/widgets/auth_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:phone_form_field/phone_form_field.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});
  static const String pageName = 'signup_page';

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  PhoneController numberController = PhoneController();

  FocusNode emailFocusNode = FocusNode();
  FocusNode nameFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();
  FocusNode numberFocusNode = FocusNode();
  FocusNode btnFocusNode = FocusNode();
  FocusNode confirmPasswordFocusNode = FocusNode();
  FocusNode usernameFocusNode = FocusNode();
  ValueNotifier<TextEditingController> usernameController = ValueNotifier(
    TextEditingController(),
  );
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    nameController.dispose();
    usernameController.dispose();
    usernameController.value.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    numberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('Sign up screen called');
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is LoadingAuthState) {
          EasyLoading.show(
            status: 'Creating your account...',
            dismissOnTap: false,
          );
        }
        if (state is LoadedAuthState) {
          EasyLoading.dismiss();
        }
        if (state is LoadedSignupAuthState) {
          showToast(
            'Verification link has sent to your email, please verify! If you dont see the link then please check the spam folder.',
            second: 10,
          );
          Navigator.pop(context);
        }
        if (state is ErrorAuthState) {
          var error = state.error;
          EasyLoading.dismiss();
          showToast(error, color: Colors.red);
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              const SliverAppBar(),
              SliverToBoxAdapter(
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      const Padding(
                        padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
                        child: Row(
                          mainAxisAlignment: .start,
                          children: [
                            SizedBox(height: 50),
                            Text(
                              ' Register your Account',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 25,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      AuthTextfieldWidget(
                        controller: emailController,
                        hint: 'example@gmail.com',
                        focusNode: emailFocusNode,
                        title: 'Email',
                        validator: emailValidator,
                        onChanged: (value) {
                          var username = getEmailName(value);
                          usernameController.value.text = username;
                        },
                        onFieldSubmitted: (value) {
                          FocusScope.of(context).requestFocus(nameFocusNode);
                        },
                        prefixIcon: Icons.email,
                      ),

                      ValueListenableBuilder(
                        valueListenable: usernameController,
                        builder: (context, value, child) {
                          return AuthTextfieldWidget(
                            controller: value,
                            hint: 'shaban55',
                            focusNode: usernameFocusNode,
                            title: 'Username',
                            readOnly: true,
                            onFieldSubmitted: (value) {
                              FocusScope.of(
                                context,
                              ).requestFocus(passwordFocusNode);
                            },
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Username is required';
                              }
                              return null;
                            },
                            prefixIcon: Icons.person,
                          );
                        },
                      ),
                      AuthTextfieldWidget(
                        controller: nameController,
                        hint: 'Shaban Bhatti',
                        focusNode: nameFocusNode,

                        title: 'Name',
                        validator: nameValidator,
                        onFieldSubmitted: (value) {
                          FocusScope.of(context).requestFocus(numberFocusNode);
                        },
                        prefixIcon: Icons.person,
                      ),

                      AuthCountriesTextfield(
                        controller: numberController,
                        focusNode: numberFocusNode,
                        onSubmitted: (value) {
                          FocusScope.of(
                            context,
                          ).requestFocus(usernameFocusNode);
                        },
                      ),

                      AuthTextfieldWidget(
                        controller: passwordController,
                        hint: 'Password',
                        focusNode: passwordFocusNode,
                        title: 'Password',
                        validator: passwordValidator,
                        onFieldSubmitted: (value) {
                          FocusScope.of(
                            context,
                          ).requestFocus(confirmPasswordFocusNode);
                        },
                        prefixIcon: Icons.lock,
                        isObscure: true,
                      ),

                      AuthTextfieldWidget(
                        controller: confirmPasswordController,
                        hint: 'Confirm Password',
                        focusNode: confirmPasswordFocusNode,
                        title: 'Confirm Password',
                        validator: (value) {
                          return confirmPasswordValidator(
                            value,
                            passwordController.text.trim(),
                          );
                        },
                        onFieldSubmitted: (value) {
                          FocusScope.of(context).requestFocus(btnFocusNode);
                        },
                        prefixIcon: Icons.lock,
                        isObscure: true,
                      ),

                      const SizedBox(height: 0),

                      AppBtnWidget(
                        focusNode: btnFocusNode,
                        btnTitle: 'Create account',
                        onTap: () {
                          var validate = formKey.currentState!.validate();
                          if (validate) {
                            context.read<AuthBloc>().add(
                              SignupAuthEvent(
                                userEntity: UserEntity(
                                  createdAt: DateTime.now().toString(),
                                  email: emailController.text.trim(),
                                  name: nameController.text.trim(),
                                  phoneNumber:
                                      numberController.value.international,
                                  username: usernameController.value.text
                                      .trim(),
                                ),
                                password: passwordController.text.trim(),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
