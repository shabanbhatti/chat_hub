import 'package:chat_app/core/constants/constant_texts.dart';
import 'package:chat_app/features/app/pages/home_page.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth%20bloc/auth_bloc.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth%20bloc/auth_event.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth%20bloc/auth_state.dart';
import 'package:chat_app/features/auth/presentation/screens/auth%20screens/login_page.dart';
import 'package:chat_app/features/auth/presentation/widgets/app_logo_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});
  static const String pageName = 'intro_page';
  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> scale;
  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    scale = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: animationController, curve: Curves.bounceInOut),
    );
    animationController.forward();

    context.read<AuthBloc>().add(LoggedSessionEvent());
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is LoadedLoggedSessionAuthState) {
          var isLogged = state.isLogged;
          Future.delayed(const Duration(seconds: 2), () {
            if (isLogged) {
              Navigator.pushNamedAndRemoveUntil(
                context,
                HomePage.pageName,
                (route) => false,
              );
            } else {
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(LoginPage.pageName, (route) => false);
            }
          });
        }
      },
      child: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 100),
                ScaleTransition(
                  scale: scale,
                  child: Hero(
                    tag: 'intro_hero',
                    child: const AppLogoWidget(radius: 150),
                  ),
                ),
                const SizedBox(height: 30),
                Shimmer.fromColors(
                  baseColor: Colors.black,
                  highlightColor: Colors.yellow,
                  child: Text(
                    appTitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
