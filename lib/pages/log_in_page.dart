import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:scholarchat/blocs/bloc/auth_bloc.dart';
import 'package:scholarchat/constans.dart';
import 'package:scholarchat/cuibts/chat_cuibt/chat_cubit.dart';

import 'package:scholarchat/helper/show_Snackbar.dart';
import 'package:scholarchat/pages/chat_page.dart';
import 'package:scholarchat/pages/register_page.dart';
import 'package:scholarchat/widgets/custom_button.dart';
import 'package:scholarchat/widgets/custom_text_field.dart';

class LogInScreen extends StatelessWidget {
  LogInScreen({super.key});

  static String id = 'LogInScreen';

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String? email;
  String? password;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          BlocProvider.of<ChatCubit>(context).GetMessaes();
          Navigator.pushNamed(context, ChatPage.id, arguments: email);
        } else if (state is LoginFailure) {
          ShowSnakBar(context, 'somthing went wrong');
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: state is LoginLoading,
          child: Scaffold(
            backgroundColor: KprimaryColor,
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Form(
                key: formKey,
                child: ListView(
                  children: [
                    const SizedBox(height: 75),
                    Image.asset('assets/images/scholar.png', height: 100),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          'Scholar Chat',
                          style: TextStyle(
                            fontSize: 30,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 75),
                    const Text(
                      'log in',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    CustomFormTextField(
                      onchanged: (data) {
                        email = data;
                      },
                      hintText: 'Enter your email',
                    ),
                    const SizedBox(height: 10),
                    CustomFormTextField(
                      obscureText: true,
                      onchanged: (data) {
                        password = data;
                      },
                      hintText: 'Enter your password',
                    ),
                    const SizedBox(height: 40),
                    CustomButton(
                      ontap: () {
                        if (formKey.currentState!.validate()) {
                          BlocProvider.of<AuthBloc>(
                            context,
                          ).add(loginEvent(email: email!, password: password!));
                        }
                      },
                      text: 'log in',
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'don\'t have an account? ',
                          style: TextStyle(color: Colors.white),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              RegisterPage.id,
                              arguments: email,
                            );
                          },
                          child: const Text(
                            'register',
                            style: TextStyle(
                              color: Color(0xffC7EDE6),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
