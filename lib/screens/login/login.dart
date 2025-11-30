import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/common/components/custom_text_field.dart';
import 'package:untitled/common/text_styles.dart';
import 'package:untitled/screens/home/home.dart';

import '../../store/user/user.dart';
import '../../store/user/user_bloc.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocListener<UserBloc, UserState>(
      listener: (context, state) {

      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 0),
                //нужна реализация с spacers
                Column(
                  children: [
                    Image.asset('images/doc.png'),
                    Text(
                      'Добро пожаловать',
                      textAlign: TextAlign.center,
                      style: CustomTextStyles.titleLittleGray,
                    ),
                    const SizedBox(height: 80),
                    CustomTextField(title: 'email', controller: emailController, obscure: false ),
                    const SizedBox(height: 16),
                    CustomTextField(title: 'Password', controller: passwordController, obscure: false,),
                  ],
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    final user = User(
                      email: emailController.text,
                      password: passwordController.text,
                    );
                    context.read<UserBloc>().add(LoginEvent(user: user));
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => HomeScreen()),
                    );
                  },
                  child: const Text(
                    'Войти',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}