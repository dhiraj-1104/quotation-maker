import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotation_maker/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:quotation_maker/feature/auth/presentation/cubit/auth_state.dart';
import 'package:quotation_maker/routes.dart';
import 'package:quotation_maker/utils/helper/show_custom_banner.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthMessage) {
            showCustomBanner(context, state.msg);
          } else if (state is AuthError) {
            showCustomBanner(context, state.errorMessage);
          }
        },
        builder: (context, state) {
          if(state is AuthLoading){
            return Center(child: CircularProgressIndicator(),);
          }
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: _emailController,
                decoration: InputDecoration(hintText: "email"),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _passwordController,
                decoration: InputDecoration(hintText: "password"),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  context.read<AuthCubit>().registerWithEmail(
                    _emailController.text.toString(),
                    _passwordController.text.toString(),
                  );
                },
                child: Text("Register Now"),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, AppRouter.login);
                },
                child: Text("Already HAve a Account"),
              ),
            ],
          );
        },
      ),
    );
  }
}
