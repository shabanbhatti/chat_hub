import 'package:chat_app/config/Di/injectors.dart';
import 'package:chat_app/core/shared%20domain/usercases/get_user_uid_usercase.dart';
import 'package:chat_app/features/app/pages/home_page.dart';
import 'package:chat_app/features/auth/presentation/screens/auth%20screens/forgot_password_page.dart';
import 'package:chat_app/features/auth/presentation/screens/auth%20screens/login_page.dart';
import 'package:chat_app/features/auth/presentation/screens/auth%20screens/signup_page.dart';
import 'package:chat_app/features/auth/presentation/screens/initial%20screens/decide_page.dart';
import 'package:chat_app/features/auth/presentation/screens/initial%20screens/intro_page.dart';
import 'package:chat_app/features/auth/presentation/screens/initial%20screens/splash_screens.dart';
import 'package:chat_app/features/chat/presentation/screens/search_page.dart';
import 'package:chat_app/features/friends/domain/usecases/add_all_non_friends_usecase.dart';
import 'package:chat_app/features/friends/domain/usecases/get_all_non_friends_usecase.dart';
import 'package:chat_app/features/friends/domain/usecases/send_request_usecase.dart';
import 'package:chat_app/features/friends/presentation/bloc/friend%20bloc/friends_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Route<dynamic> onGenerateRoute(RouteSettings rs) {
  switch (rs.name) {
    case SplashScreen.pageName:
      return CupertinoPageRoute(builder: (context) => const SplashScreen());
    case IntroPage.pageName:
      return CupertinoPageRoute(builder: (context) => const IntroPage());
    case DecidePage.pageName:
      return CupertinoPageRoute(builder: (context) => const DecidePage());
    case LoginPage.pageName:
      return CupertinoPageRoute(builder: (context) => const LoginPage());
    case SignupPage.pageName:
      return CupertinoPageRoute(builder: (context) => const SignupPage());

    case SearchPage.pageName:
      return _CustomRouteTransition(child: SearchPage());

    case ForgotPasswordPage.pageName:
      return CupertinoPageRoute(
        builder: (context) => const ForgotPasswordPage(),
      );
    case HomePage.pageName:
      return CupertinoPageRoute(
        builder: (context) => MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) {
                return FriendsBloc(
                  addAllNonFriendsUsecase: getIt<AddAllNonFriendsUsecase>(),
                  getUserUidUsecase: getIt<GetUserUidUsecase>(),
                  getAllNonFriendsUsecase: getIt<GetAllNonFriendsUsecase>(),
                  sendRequestUsecase: getIt<SendRequestUsecase>(),
                );
              },
            ),
          ],
          child: const HomePage(),
        ),
      );

    default:
      return CupertinoPageRoute(builder: (context) => const SizedBox());
  }
}

class _CustomRouteTransition extends PageRouteBuilder {
  final Widget child;
  _CustomRouteTransition({required this.child})
    : super(
        reverseTransitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (context, animation, secondaryAnimation) {
          return child;
        },
        barrierColor: Colors.white,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation.drive(Tween(begin: 0.0, end: 1.0)),
            child: SlideTransition(
              position: animation.drive(
                Tween(begin: Offset(0, 0.0), end: Offset.zero),
              ),
              child: child,
            ),
          );
        },
      );
}
