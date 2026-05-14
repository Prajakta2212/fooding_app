import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:itemlist/services/auth_service.dart';

abstract class AuthEvent {}

class LoginEvent extends AuthEvent {
  final String email;
  final String password;

  LoginEvent(this.email, this.password);
}
abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}
class SignupEvent extends AuthEvent {
  final String email;
  final String password;

  SignupEvent(this.email, this.password);
}


class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService authService = AuthService();

  AuthBloc() : super(AuthInitial()) {

    /// LOGIN
    on<LoginEvent>((event, emit) async {
      emit(AuthLoading());

      try {
        await authService.login(event.email, event.password);
        emit(AuthSuccess());
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });

    /// SIGNUP
    on<SignupEvent>((event, emit) async {
      emit(AuthLoading());

      try {
        await authService.signup(event.email, event.password);
        emit(AuthSuccess());
      } catch (e) {
  String message = "Something went wrong";

  if (e.toString().contains('user-not-found')) {
    message = "User not registered";
  } else if (e.toString().contains('wrong-password')) {
    message = "Incorrect password";
  } 

  emit(AuthError(message));
}
    });
  }
}