import 'package:crc_hr_app/bloc/auth/auth_event.dart';
import 'package:crc_hr_app/bloc/auth/auth_state.dart';
import 'package:crc_hr_app/data/api/dio_client.dart';
import 'package:crc_hr_app/data/repositories/auth_repository.dart';
import 'package:crc_hr_app/utils/secure_storage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SecureStorage storageService = SecureStorage();
  final AuthRepository auth = AuthRepository(DioClient().dio);

  AuthBloc() : super(AuthInitialState()) {
    on<AppStarted>((event, emit) async {
      emit(AuthLoadingState());
      final token = await storageService.getToken();
      if (token != null) {
        final result = await auth.fetchCurrentUser();
        if (result.success == true && result.data != null) {
          emit(AuthAuthenticatedState());
        } else {
          emit(AuthErrorState(message: result.message));
        }
      } else {
        emit(AuthUnauthenticatedState());
      }
    });
    on<LoggedIn>((event, emit) async {
      emit(AuthLoadingState());
      final result = await auth.login(event.email, event.password);
      if (result.success == true) {
        await storageService.saveToken(result.data!.token);
        emit(AuthSignInSuccess());
      } else {
        emit(AuthErrorState(message: result.message));
      }
    });
    on<LoggedOut>((event, emit) async {
      await storageService.deleteToken();
      emit(AuthUnauthenticatedState());
    });
  }
}
