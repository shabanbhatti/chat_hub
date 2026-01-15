import 'dart:developer';

import 'package:chat_app/config/Di/injectors.dart';
import 'package:chat_app/config/routes/routes.dart';
import 'package:chat_app/core/shared%20domain/usercases/get_user_uid_usercase.dart';
import 'package:chat_app/core/shared%20domain/usercases/signout_usecase.dart';
import 'package:chat_app/features/auth/domain/usercases/forgot_password_usecase.dart';
import 'package:chat_app/features/auth/domain/usercases/logged_session_usecase.dart';
import 'package:chat_app/features/auth/domain/usercases/login_usecase.dart';
import 'package:chat_app/features/auth/domain/usercases/signup_usecase.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth%20bloc/auth_bloc.dart';
import 'package:chat_app/features/auth/presentation/screens/initial%20screens/decide_page.dart';
import 'package:chat_app/features/chat/domain/usecases/get_all_users_usercase.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat%20bloc/chat_bloc.dart';
import 'package:chat_app/features/user%20profile/domain/usecases/get_user_usercase.dart';
import 'package:chat_app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // await FirebaseAuth.instance.useAuthEmulator('localhost', 9099);
  // FirebaseFirestore.instance.useFirestoreEmulator('localhost', 8080);
  // FirebaseStorage.instance.useStorageEmulator('localhost', 9199);
  // FirebaseFunctions.instance.useFunctionsEmulator('localhost', 5001);
  await getItInit();
  log('Firebase initialized successfully');
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) {
            return ChatBloc(
              getAllUsersUsercase: getIt<GetAllUsersUsercase>(),
              signoutUsecase: getIt<SignoutUsecase>(),
              getUserUsercase: getIt<GetUserUsercase>(),
              getUserUidUsecase: getIt<GetUserUidUsecase>(),
            );
          },
        ),

        BlocProvider(
          create: (context) => AuthBloc(
            loginUsecase: getIt<LoginUsecase>(),
            signupUsecase: getIt<SignupUsecase>(),

            forgotPasswordUsecase: getIt<ForgotPasswordUsecase>(),
            loggedSessionUsecase: getIt<LoggedSessionUsecase>(),
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: DecidePage.pageName,
      onGenerateRoute: onGenerateRoute,
      builder: EasyLoading.init(),
    );
  }
}
