import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../services/auth_service.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService authService;

  AuthBloc(this.authService) : super(AuthInitial()) {
    on<SignupEvent>(_onSignup);
    on<LoginEvent>(_onLogin);
    on<VerifyOtpEvent>(_onVerifyOtp);
    on<LogoutEvent>(_onLogout);
  }

  Future<void> _onSignup(SignupEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final response = await authService.signup(event.name, event.email, event.phone, event.password);
      if (response['status'] == 'success') {
        emit(AuthSuccess('Signup successful. Please verify OTP.'));
      } else {
        emit(AuthFailure(response['message'] ?? 'Signup failed'));
      }
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final response = await authService.login(event.email, event.password);
      if (response['status'] == 'success') {
        emit(AuthAuthenticated());
      } else {
        emit(AuthFailure(response['message'] ?? 'Login failed'));
      }
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onVerifyOtp(VerifyOtpEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final response = await authService.verifyOtp(event.otp);
      if (response['status'] == 'success') {
        emit(AuthSuccess('OTP verified successfully.'));
      } else {
        emit(AuthFailure(response['message'] ?? 'OTP verification failed'));
      }
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    await authService.logout();
    emit(AuthUnauthenticated());
  }
}
