import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotation_maker/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:quotation_maker/feature/auth/presentation/cubit/auth_state.dart';
import 'package:quotation_maker/feature/auth/presentation/screens/register_screen.dart';
import 'package:quotation_maker/routes.dart';
import 'package:quotation_maker/utils/helper/show_custom_banner.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit,AuthState>(
        listener: (context, state) {
          if(state is AuthMessage){
            showCustomBanner(context, state.msg);
          }else if(state is AuthError){
            showCustomBanner(context, state.errorMessage);
          }
        },
        builder: (context,state) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: _emailController,
                decoration: InputDecoration(hintText: "Email"),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _passwordController,
                decoration: InputDecoration(hintText: "password"),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  final email = _emailController.text.toString();
                  final password = _passwordController.text.toString();
                  context.read<AuthCubit>().loginWithEmail(email, password);
                  log("Tab on the Button");
                },
                child: Text("Login"),
              ),
              SizedBox(height: 10),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(
                    context,
                    AppRouter.register
                  );
                },
                child: Text("New Account"),
              ),
              SizedBox(height: 10),
              TextButton(onPressed: () {
                Navigator.pushNamed(context, AppRouter.forgotPassword);
              }, child: Text("Forgot Password")),
            ],
          );
        }
      ),
    );
  }
}
