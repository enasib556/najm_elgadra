import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/session_cubit/project_model.dart';
import 'package:hr/core/services/location_service.dart';
import 'package:hr/features/profile/data/model/profile_info.dart';
import 'package:hr/features/profile/data/repo/profile_repo.dart';

class ProfileState {
  final bool loading;
  final String? error;
  final ProfileExtras extras;
  final List<ProjectModel>? sites;

  const ProfileState({this.loading = false, this.error, this.extras = const ProfileExtras(), this.sites});
}

/// Custody / documents for the profile and the sites list (with distance).
class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepo _repo;
  final LocationService _location;

  ProfileCubit(this._repo, this._location) : super(const ProfileState());

  Future<void> loadExtras() async {
    final r = await _repo.extras();
    if (isClosed) return;
    r.when(
      success: (e) => emit(ProfileState(extras: e, sites: state.sites)),
      failure: (f) => emit(ProfileState(extras: state.extras, sites: state.sites, error: f.getAllError())),
    );
  }

  /// Sites with distance when a GPS fix is available.
  Future<void> loadSites() async {
    emit(ProfileState(loading: true, extras: state.extras, sites: state.sites));
    final fix = await _location.current();
    final r = await _repo.projects(lat: fix.lat, lng: fix.lng);
    if (isClosed) return;
    r.when(
      success: (s) => emit(ProfileState(extras: state.extras, sites: s)),
      failure: (f) => emit(ProfileState(extras: state.extras, sites: state.sites, error: f.getAllError())),
    );
  }
}
