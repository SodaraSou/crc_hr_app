import 'package:crc_hr_app/bloc/auth/auth_bloc.dart';
import 'package:crc_hr_app/bloc/auth/auth_event.dart';
import 'package:crc_hr_app/bloc/auth/auth_state.dart';
import 'package:crc_hr_app/screens/widget_tree.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController controllerEmail = TextEditingController();
  final TextEditingController controllerPassword = TextEditingController();

  @override
  void dispose() {
    controllerEmail.dispose();
    controllerPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double widthScreen = MediaQuery.of(context).size.width;
    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state is AuthLoadingState) {
            return Center(child: CircularProgressIndicator());
          }
          return Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return FractionallySizedBox(
                      widthFactor: widthScreen > 500 ? 0.5 : 1.0,
                      child: Column(
                        children: [
                          // Lottie.asset('assets/lotties/home.json'),
                          const SizedBox(height: 20.0),
                          TextField(
                            controller: controllerEmail,
                            decoration: InputDecoration(
                              hintText: "Email",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15.0),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10.0),
                          TextField(
                            controller: controllerPassword,
                            obscureText: true,
                            decoration: InputDecoration(
                              hintText: "Password",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15.0),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          FilledButton(
                            onPressed: () => onLoginPressed(),
                            style: FilledButton.styleFrom(
                              minimumSize: const Size(double.infinity, 40.0),
                            ),
                            child: const Text("Login"),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        },
        listener: (context, state) {
          if (state is AuthSignInSuccess) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => WidgetTree()),
            );
          }
          if (state is AuthErrorState) {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text("Error"),
                content: Text(state.message),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("OK"),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }

  void onLoginPressed() {
    final email = controllerEmail.text.trim();
    final password = controllerPassword.text;

    if (email.isNotEmpty && password.isNotEmpty) {
      context.read<AuthBloc>().add(LoggedIn(email, password));
    }
  }
}
