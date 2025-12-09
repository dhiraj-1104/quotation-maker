import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotation_maker/feature/auth/domain/entities/user_entity.dart';
import 'package:quotation_maker/feature/auth/presentation/cubit/auth_cubit.dart';


class EmailVerifyScreen extends StatefulWidget {
  final UserEntity user;
  const EmailVerifyScreen({super.key, required this.user});

  @override
  State<EmailVerifyScreen> createState() => _EmailVerifyScreenState();
}

class _EmailVerifyScreenState extends State<EmailVerifyScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<AuthCubit>().verifyEmail();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Verify the Email"),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                context.read<AuthCubit>().reload(widget.user);
              },
              child: Text("After Verification Click here"),
            ),
          ],
        ),
      ),
    );
  }
}
