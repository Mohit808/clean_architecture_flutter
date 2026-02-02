import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/login_cubit.dart';
import '../bloc/login_state.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login"),),
      body: BlocConsumer<LoginCubit,LoginState>(builder: (context,state){
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(spacing: 24,children: [
            TextField(controller: emailController,),
            TextField(controller: passwordController,),
            ElevatedButton(onPressed: (){
              if(state is! LoginLoading){
                context.read<LoginCubit>().login(emailController.text, passwordController.text);
              }
            }, child: Text("Login")),
          ],),
        );
      }, listener: (context,state){
        if (state is LoginError){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      }),
    );
  }
}
