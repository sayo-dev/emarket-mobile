import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../data/models/user_profile_response.dart';
import '../../data/repository/profile_repository.dart';
import '../../../../shared/services/app_globals.dart';

part 'profile_event.dart';
part 'profile_state.dart';

@injectable
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository _repository;
  final AppGlobals _appGlobals;

  ProfileBloc(this._repository, this._appGlobals) : super(ProfileInitial()) {
    on<ProfileRequested>(_onProfileRequested);
  }

  Future<void> _onProfileRequested(
    ProfileRequested event,
    Emitter<ProfileState> emit,
  ) async {
    final cachedUser = _appGlobals.userNotifier.value;
    if (cachedUser != null) {
      emit(ProfileLoaded(cachedUser));
    } else {
      emit(ProfileLoading());
    }

    final result = await _repository.getProfile();
    await result.fold(
      (error) async {
        if (cachedUser == null) {
          emit(ProfileError(error));
        }
      },
      (profile) async {
        await _appGlobals.setUser(profile);
        emit(ProfileLoaded(profile));
      },
    );
  }
}
