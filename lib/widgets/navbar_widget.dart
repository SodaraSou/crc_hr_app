import 'package:crc_hr_app/bloc/navigation/navigation_bloc.dart';
import 'package:crc_hr_app/bloc/navigation/navigation_event.dart';
import 'package:crc_hr_app/bloc/navigation/navigation_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationBloc, NavigationState>(
      builder: (context, state) {
        return NavigationBar(
          destinations: [
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
          ],
          onDestinationSelected: (int selectedIndex) {
            context.read<NavigationBloc>().add(
              NavigationSelectIndexEvent(selectedIndex),
            );
          },
          selectedIndex: state.selectedIndex,
        );
      },
    );
  }
}
