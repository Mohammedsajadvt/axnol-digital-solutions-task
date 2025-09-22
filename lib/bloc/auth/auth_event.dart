part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class SignupEvent extends AuthEvent {
  final String name;
  final String email;
  final String phone;
  final String password;

  const SignupEvent(this.name, this.email, this.phone, this.password);

  @override
  List<Object> get props => [name, email, phone, password];
}

class LoginEvent extends AuthEvent {
  final String email;
  final String password;

  const LoginEvent(this.email, this.password);

  @override
  List<Object> get props => [email, password];
}

class VerifyOtpEvent extends AuthEvent {
  final String otp;

  const VerifyOtpEvent(this.otp);

  @override
  List<Object> get props => [otp];
}

class LogoutEvent extends AuthEvent {}
