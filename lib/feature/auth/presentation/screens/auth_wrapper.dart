import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotation_maker/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:quotation_maker/feature/auth/presentation/cubit/auth_state.dart';
import 'package:quotation_maker/feature/auth/presentation/screens/auth_screen.dart';
import 'package:quotation_maker/feature/auth/presentation/screens/home_screen.dart';
import 'package:quotation_maker/utils/helper/show_custom_banner.dart';

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if(state is AuthMessage){
            log("${state.msg}");
            showCustomBanner(context, state.msg);
          }else if(state is AuthError){
            log("${state.errorMessage}");
            showCustomBanner(context, state.errorMessage);
          }

        },
        builder: (context, state) {
          if (state is AuthLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is AuthAuthenticated) {
            return HomeScreen(user: state.user);
          }
          return AuthScreen();
        },
      ),
    );
  }
}
