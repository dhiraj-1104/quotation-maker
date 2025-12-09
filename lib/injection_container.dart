import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:quotation_maker/feature/auth/data/datasources/auth_local_cache.dart';
import 'package:quotation_maker/feature/auth/data/datasources/firebase_auth_remote.dart';
import 'package:quotation_maker/feature/auth/data/repository/auth_repository_impl.dart';
import 'package:quotation_maker/feature/auth/domain/repository/auth_repository.dart';
import 'package:quotation_maker/feature/auth/domain/usecases/forgot_password_usecase.dart';
import 'package:quotation_maker/feature/auth/domain/usecases/get_cached_user_usecase.dart';
import 'package:quotation_maker/feature/auth/domain/usecases/login_with_email_usecase.dart';
import 'package:quotation_maker/feature/auth/domain/usecases/logout_usecase.dart';
import 'package:quotation_maker/feature/auth/domain/usecases/register_with_email_usecase.dart';
import 'package:quotation_maker/feature/auth/domain/usecases/reload_usecase.dart';
import 'package:quotation_maker/feature/auth/domain/usecases/verify_email_usecase.dart';
import 'package:quotation_maker/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> init() async {
  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => FirebaseAuth.instance);

  sl.registerLazySingleton(() => FirebaseAuthRemote(auth: sl()));
  sl.registerLazySingleton(() => AuthLocalCache(prefs: prefs));

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remote: sl(), authCache: sl()),
  );

  sl.registerLazySingleton(() => GetCachedUserUseCase(authRepo: sl()));

  sl.registerLazySingleton(() => LoginWithEmailUseCase(authRepo: sl()));

  sl.registerLazySingleton(() => LogoutUseCase(authRepo: sl()));

  sl.registerLazySingleton(() => RegisterWithEmailUseCase(authRepo: sl()));
  sl.registerLazySingleton(() => VerifyEmailUseCase(authRepo: sl()));
  sl.registerLazySingleton(() => ReloadUseCase(authRepo: sl()));
  sl.registerLazySingleton(() => ForgotPasswordUseCase(authRepo: sl()),);

  sl.registerLazySingleton(
    () => AuthCubit(
      loginWithEmailUseCase: sl<LoginWithEmailUseCase>(),
      registerWithEmailUseCase: sl<RegisterWithEmailUseCase>(),
      getCachedUserUseCase: sl<GetCachedUserUseCase>(),
      logoutUseCase: sl<LogoutUseCase>(),
      verifyEmailUseCase: sl<VerifyEmailUseCase>(),
      forgotPasswordUseCase: sl<ForgotPasswordUseCase>(),
      reloadUseCase: sl<ReloadUseCase>()
    ),
  );
}
