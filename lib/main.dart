import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotation_maker/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:quotation_maker/feature/auth/presentation/screens/auth_wrapper.dart';
import 'package:quotation_maker/injection_container.dart';
import 'package:quotation_maker/routes.dart';




void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await init();
  runApp(MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<AuthCubit>()..autoLogin(),)
      ],
      child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateRoute: AppRouter.generateRoute,
      title: 'Flutter Demo',
      theme: ThemeData(
      ),
      home: const AuthWrapper(),
    );
  }
}

