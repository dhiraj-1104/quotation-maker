import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotation_maker/feature/auth/domain/entities/user_entity.dart';
import 'package:quotation_maker/feature/auth/presentation/cubit/auth_cubit.dart';

class HomeScreen extends StatelessWidget {
  final UserEntity user;
  const HomeScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text(user.email ?? "Empty"),
          ),
          ElevatedButton(onPressed: () {
            log("Clicked logout");
            context.read<AuthCubit>().logout();
          }, child: Text("Logout"))
        ],
      ),
    );
  }
}
