import 'package:chat_app/core/services/shared_preferences_service.dart';
import 'package:chat_app/core/shared%20domain/usercases/get_user_uid_usercase.dart';
import 'package:chat_app/core/shared%20domain/usercases/insert_user_usecase.dart';
import 'package:chat_app/core/shared%20domain/usercases/signout_usecase.dart';
import 'package:chat_app/features/auth/data/remote%20datasource/auth_datasource.dart';
import 'package:chat_app/features/auth/data/repository%20impl/auth_repository_impl.dart';
import 'package:chat_app/features/auth/domain/repository/auth_repository.dart';
import 'package:chat_app/features/auth/domain/usercases/forgot_password_usecase.dart';
import 'package:chat_app/features/auth/domain/usercases/get_user_uid_usecase_impl.dart';
import 'package:chat_app/features/auth/domain/usercases/logged_session_usecase.dart';
import 'package:chat_app/features/auth/domain/usercases/login_usecase.dart';
import 'package:chat_app/features/auth/domain/usercases/signout_usecase.dart';
import 'package:chat_app/features/auth/domain/usercases/signup_usecase.dart';
import 'package:chat_app/features/chat/data/datasource/chat_remote_datasource.dart';
import 'package:chat_app/features/chat/data/repository%20impl/chat_repository_impl.dart';
import 'package:chat_app/features/chat/domain/repository/chat_repository.dart';
import 'package:chat_app/features/chat/domain/usecases/get_all_users_usercase.dart';
import 'package:chat_app/features/friends/data/remote%20datasource/friend_datasource.dart';
import 'package:chat_app/features/friends/data/repository%20impl/friends_repositoryimpl.dart';
import 'package:chat_app/features/friends/domain/repository/friends_repository.dart';
import 'package:chat_app/features/friends/domain/usecases/add_all_non_friends_usecase.dart';
import 'package:chat_app/features/friends/domain/usecases/get_all_non_friends_usecase.dart';
import 'package:chat_app/features/friends/domain/usecases/send_request_usecase.dart';
import 'package:chat_app/features/user%20profile/data/datasource/user_datasource.dart';
import 'package:chat_app/features/user%20profile/data/repository%20impl/user_repository_impl.dart';
import 'package:chat_app/features/user%20profile/domain/repository/user_repository.dart';
import 'package:chat_app/features/user%20profile/domain/usecases/get_user_usercase.dart';
import 'package:chat_app/features/user%20profile/domain/usecases/insert_user_usecase.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

GetIt getIt = GetIt.instance;

Future<void> getItInit() async {
  getIt.registerSingletonAsync<SharedPreferencesService>(() async {
    final sp = await SharedPreferences.getInstance();
    return SharedPreferencesService(sp: sp);
  });
  await getIt.isReady<SharedPreferencesService>();

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      authDatasource: AuthDatasourceImpl(firebaseAuth: FirebaseAuth.instance),
    ),
  );

  getIt.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(
      userDatasource: UserDatasourceImpl(
        firebaseFirestore: FirebaseFirestore.instance,
      ),
    ),
  );

  getIt.registerLazySingleton<FriendsRepository>(
    () => FriendsRepositoryimpl(
      friendDatasource: FriendDatasourceImpl(
        firebaseFirestore: FirebaseFirestore.instance,
        firebaseFunctions: FirebaseFunctions.instance,
      ),
    ),
  );

  getIt.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(
      chatRemoteDatasource: ChatRemoteDatasourceImpl(
        firebaseFirestore: FirebaseFirestore.instance,
      ),
    ),
  );

  getIt.registerLazySingleton<SignoutUsecase>(
    () => SignoutUsecaseImpl(authRepository: getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<GetUserUsercase>(
    () => GetUserUsercase(userRepository: getIt<UserRepository>()),
  );

  getIt.registerLazySingleton<GetUserUidUsecase>(
    () => GetUserUidUsecaseImpl(authRepository: getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<AddAllNonFriendsUsecase>(
    () =>
        AddAllNonFriendsUsecase(friendsRepository: getIt<FriendsRepository>()),
  );

  getIt.registerLazySingleton<GetAllNonFriendsUsecase>(
    () =>
        GetAllNonFriendsUsecase(friendsRepository: getIt<FriendsRepository>()),
  );

  getIt.registerLazySingleton<LoginUsecase>(
    () => LoginUsecase(authRepository: getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<InsertUserUsecase>(
    () => InsertUserUsecaseImpl(userRepository: getIt<UserRepository>()),
  );

  getIt.registerLazySingleton<SignupUsecase>(
    () => SignupUsecase(
      authRepository: getIt<AuthRepository>(),
      insertUserUsecase: getIt<InsertUserUsecase>(),
    ),
  );

  getIt.registerLazySingleton<ForgotPasswordUsecase>(
    () => ForgotPasswordUsecase(authRepository: getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<LoggedSessionUsecase>(
    () => LoggedSessionUsecase(authRepository: getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<SendRequestUsecase>(
    () => SendRequestUsecase(friendsRepository: getIt<FriendsRepository>()),
  );

  getIt.registerLazySingleton<GetAllUsersUsercase>(
    () => GetAllUsersUsercase(chatRepository: getIt<ChatRepository>()),
  );
}
