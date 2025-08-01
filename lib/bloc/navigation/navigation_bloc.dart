import 'package:crc_hr_app/bloc/navigation/navigation_event.dart';
import 'package:crc_hr_app/bloc/navigation/navigation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NavigationBloc extends Bloc<NavigationEvent, NavigationState> {
  NavigationBloc() : super(NavigationSelectedState(0)) {
    on<NavigationSelectIndexEvent>((event, emit) {
      emit(NavigationSelectedState(event.selectedIndex));
    });
  }
}
