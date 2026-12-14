import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/app_features/session_cubit/session_repo.dart';
import 'package:hr/core/app_features/settings_cubit/settings_cubit.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/services/camera_service.dart';
import 'package:hr/core/services/device_binding.dart';
import 'package:hr/core/services/device_service.dart';
import 'package:hr/core/services/location_service.dart';
import 'package:hr/features/auth/logic/login_cubit/login_cubit.dart';
import 'package:hr/features/auth/logic/password_cubit/password_cubit.dart';
import 'package:hr/features/home/data/repo/home_repo.dart';
import 'package:hr/features/home/logic/home_cubit/home_cubit.dart';
import 'package:hr/features/inbox/data/repo/inbox_repo.dart';
import 'package:hr/features/inbox/logic/inbox_cubit/inbox_cubit.dart';
import 'package:hr/features/manual_attendance/logic/manual_cubit/manual_cubit.dart';
import 'package:hr/features/notifications/data/notifications_repo.dart';
import 'package:hr/features/notifications/logic/notifications_cubit.dart';
import 'package:hr/features/profile/data/repo/profile_repo.dart';
import 'package:hr/features/profile/logic/profile_cubit.dart';
import 'package:hr/features/punch/data/repo/punch_repo.dart';
import 'package:hr/features/punch/logic/punch_cubit/punch_cubit.dart';
import 'package:hr/features/record/data/record_repo.dart';
import 'package:hr/features/record/logic/record_cubit.dart';
import 'package:hr/features/equipment/data/equipment_repo.dart';
import 'package:hr/features/rental/data/rental_repo.dart';
import 'package:hr/features/requests/data/repo/requests_repo.dart';
import 'package:hr/features/requests/logic/requests_cubit/requests_cubit.dart';
import 'package:hr/features/safety/data/safety_repo.dart';
import 'package:hr/features/schedule/data/repo/schedule_repo.dart';
import 'package:hr/features/schedule/logic/schedule_cubit.dart';
import 'package:hr/features/team/data/repo/team_repo.dart';
import 'package:hr/features/team/logic/team_cubit/team_cubit.dart';
import 'package:hr/nav/nav_cubit.dart';

final GetIt getIt = GetIt.instance;

void diInit() {
  // Core services
  getIt.registerLazySingleton<ApiService>(() => ApiService(Dio()));
  getIt.registerLazySingleton<LocationService>(LocationService.new);
  getIt.registerLazySingleton<DeviceService>(DeviceService.new);
  getIt.registerLazySingleton<CameraService>(CameraService.new);
  getIt.registerLazySingleton<DeviceBinding>(() => DeviceBinding(getIt<ApiService>(), getIt<DeviceService>()));

  // Repositories
  ApiService api() => getIt<ApiService>();
  getIt.registerLazySingleton<SessionRepo>(() => SessionRepo(api()));
  getIt.registerLazySingleton<HomeRepo>(() => HomeRepo(api()));
  getIt.registerLazySingleton<ScheduleRepo>(() => ScheduleRepo(api()));
  getIt.registerLazySingleton<InboxRepo>(() => InboxRepo(api()));
  getIt.registerLazySingleton<TeamRepo>(() => TeamRepo(api(), () => getIt<SessionCubit>().state.user?.id));
  getIt.registerLazySingleton<PunchRepo>(() => PunchRepo(api()));
  getIt.registerLazySingleton<RequestsRepo>(() => RequestsRepo(api()));
  getIt.registerLazySingleton<ProfileRepo>(() => ProfileRepo(api()));
  getIt.registerLazySingleton<RecordRepo>(() => RecordRepo(api()));
  getIt.registerLazySingleton<NotificationsRepo>(() => NotificationsRepo(api()));
  getIt.registerLazySingleton<RentalRepo>(() => RentalRepo(api()));
  getIt.registerLazySingleton<EquipmentRepo>(() => EquipmentRepo(api()));
  getIt.registerLazySingleton<SafetyRepo>(() => SafetyRepo(api()));

  // App-wide state (lives for the whole session; reset on logout).
  getIt.registerLazySingleton<SessionCubit>(() => SessionCubit(getIt<SessionRepo>(), getIt<DeviceBinding>()));
  getIt.registerLazySingleton<SettingsCubit>(SettingsCubit.new);
  getIt.registerLazySingleton<NavCubit>(NavCubit.new);
  getIt.registerLazySingleton<HomeCubit>(() => HomeCubit(getIt<HomeRepo>(), getIt<ScheduleRepo>(), getIt<InboxRepo>()));
  getIt.registerLazySingleton<RequestsCubit>(() => RequestsCubit(getIt<RequestsRepo>()));
  getIt.registerLazySingleton<TeamCubit>(() => TeamCubit(getIt<TeamRepo>()));

  // Screen-scoped cubits (new instance per screen).
  getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt<SessionRepo>(), getIt<DeviceService>()));
  getIt.registerFactory<PasswordCubit>(() => PasswordCubit(getIt<SessionRepo>()));
  getIt.registerFactory<PunchCubit>(
    () => PunchCubit(
      getIt<LocationService>(),
      getIt<PunchRepo>(),
      getIt<DeviceService>(),
      getIt<DeviceBinding>(),
      getIt<SessionCubit>(),
    ),
  );
  getIt.registerFactory<InboxCubit>(() => InboxCubit(getIt<InboxRepo>()));
  getIt.registerFactory<ManualCubit>(
    () => ManualCubit(getIt<RequestsRepo>(), getIt<SessionCubit>(), getIt<TeamCubit>(), getIt<CameraService>()),
  );
  getIt.registerFactory<ProfileCubit>(() => ProfileCubit(getIt<ProfileRepo>(), getIt<LocationService>()));
  getIt.registerFactory<RecordCubit>(() => RecordCubit(getIt<RecordRepo>()));
  getIt.registerFactory<ScheduleCubit>(() => ScheduleCubit(getIt<ScheduleRepo>()));
  getIt.registerFactory<NotificationsCubit>(() => NotificationsCubit(getIt<NotificationsRepo>()));
}
