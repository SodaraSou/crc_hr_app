import 'package:crc_hr_app/bloc/auth/auth_bloc.dart';
import 'package:crc_hr_app/bloc/auth/auth_event.dart';
import 'package:crc_hr_app/bloc/auth/auth_state.dart';
import 'package:crc_hr_app/bloc/navigation/navigation_bloc.dart';
import 'package:crc_hr_app/bloc/navigation/navigation_state.dart';
import 'package:crc_hr_app/screens/home_screen.dart';
import 'package:crc_hr_app/screens/profile_screen.dart';
import 'package:crc_hr_app/screens/sign_in_screen.dart';
import 'package:crc_hr_app/widgets/navbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

List<Widget> pages = [HomeScreen(), ProfileScreen()];

class WidgetTree extends StatefulWidget {
  const WidgetTree({super.key});

  @override
  State<WidgetTree> createState() => _WidgetTreeState();
}

class _WidgetTreeState extends State<WidgetTree> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthUnauthenticatedState) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => SignInScreen()),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text("CRC HR"),
          actions: [
            IconButton(
              onPressed: () {
                context.read<AuthBloc>().add(LoggedOut());
              },
              icon: Icon(Icons.logout),
            ),
          ],
        ),
        body: BlocBuilder<NavigationBloc, NavigationState>(
          builder: (context, state) {
            return pages.elementAt(state.selectedIndex);
          },
        ),
        bottomNavigationBar: NavbarWidget(),
      ),
    );
  }
}
