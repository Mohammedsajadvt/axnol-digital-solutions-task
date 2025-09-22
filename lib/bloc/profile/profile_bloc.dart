import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/user_model.dart';
import '../../services/auth_service.dart';
import '../../services/profile_service.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileService profileService;
  final AuthService authService;

  ProfileBloc(this.profileService, this.authService) : super(ProfileInitial()) {
    on<GetProfileEvent>(_onGetProfile);
    on<UpdateProfileEvent>(_onUpdateProfile);
  }

  Future<void> _onGetProfile(GetProfileEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());
    try {
      final token = await authService.getToken();
      if (token != null) {
        final user = await profileService.getProfile(token);
        emit(ProfileLoaded(user));
      } else {
        emit(ProfileError('No token found'));
      }
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  Future<void> _onUpdateProfile(UpdateProfileEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());
    try {
      final token = await authService.getToken();
      if (token != null) {
        final response = await profileService.updateProfile(token, event.profileData);
        if (response['status'] == 'success') {
          emit(ProfileUpdated('Profile updated successfully'));
          // Optionally reload profile
          add(GetProfileEvent());
        } else {
          emit(ProfileError(response['message'] ?? 'Update failed'));
        }
      } else {
        emit(ProfileError('No token found'));
      }
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }
}
