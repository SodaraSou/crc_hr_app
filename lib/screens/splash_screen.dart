import 'package:crc_hr_app/bloc/auth/auth_bloc.dart';
import 'package:crc_hr_app/bloc/auth/auth_state.dart';
import 'package:crc_hr_app/screens/sign_in_screen.dart';
import 'package:crc_hr_app/screens/widget_tree.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticatedState) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => WidgetTree()),
          );
        } else if (state is AuthUnauthenticatedState) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => SignInScreen()),
          );
        }
      },
      child: Scaffold(
        body: Center(
          child: Container(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              'assets/images/logo.png',
              height: 150.0,
              width: 150.0,
            ),
          ),
        ),
      ),
    );
  }
}
