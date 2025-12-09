import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotation_maker/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:quotation_maker/feature/auth/presentation/cubit/auth_state.dart';
import 'package:quotation_maker/utils/helper/show_custom_banner.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});
  final _emailTextEditingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Forgot Screen"), centerTitle: true),
      body: BlocConsumer<AuthCubit,AuthState>(
        listener: (context, state) {
          if(state is AuthMessage){
            showCustomBanner(context, state.msg);
          }else if(state is AuthError){
            showCustomBanner(context, state.errorMessage);
          }
        },
        builder: (context,state) {
          if(state is AuthLoading){
            return Center(child: CircularProgressIndicator(),);
          }
          return Padding(
            padding: EdgeInsetsGeometry.all(8),
            child: Column(
              children: [TextField(
                controller: _emailTextEditingController,
                decoration: InputDecoration(hintText: "Email"),
              ),
                SizedBox(height: 10,),
                ElevatedButton(onPressed: () {
                  context.read<AuthCubit>().forgotPassword(_emailTextEditingController.text.toString());
                }, child: Text("Send link"))
              ],
            ),
          );
        }
      ),
    );
  }
}
