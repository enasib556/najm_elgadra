import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/app_features/settings_cubit/settings_cubit.dart';
import 'package:hr/core/app_features/settings_cubit/settings_state.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/routing/app_router.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/nav/sign_out.dart';
import 'package:hr/core/theming/app_theme.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/core/widgets/layout/responsive_shell.dart';
import 'package:hr/l10n/app_localizations.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  final AppRouter appRouter;

  const MyApp({super.key, required this.appRouter});

  /// Colours are read at build time, so a theme switch rebuilds every element.
  static void _rebuildAll() => WidgetsBinding.instance.addPostFrameCallback((_) {
    void visit(Element e) => e
      ..markNeedsBuild()
      ..visitChildren(visit);
    WidgetsBinding.instance.rootElement?.visitChildren(visit);
  });

  /// Expired / invalid token → back to login, saying why.
  static void _onUnauthorized(String reason) {
    final session = getIt<SessionCubit>();
    if (!session.state.signedIn) return;
    session.signOut(callServer: false);
    resetSessionData();
    navigatorKey.currentState?.pushNamedAndRemoveUntil(Routes.loginScreen, (_) => false);
    final context = navigatorKey.currentContext;
    if (context != null) AppToast.show(context, reason);
  }

  @override
  Widget build(BuildContext context) {
    ApiService.onUnauthorized = _onUnauthorized;
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt<SessionCubit>()),
        BlocProvider.value(value: getIt<SettingsCubit>()),
      ],
      child: BlocConsumer<SettingsCubit, SettingsState>(
        listenWhen: (a, b) => a.dark != b.dark,
        listener: (_, _) => _rebuildAll(),
        builder: (context, settings) => MaterialApp(
          navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          onGenerateTitle: (c) => AppLocalizations.of(c).appTitle,
          theme: AppTheme.current,
          locale: settings.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          initialRoute: Routes.splashScreen,
          onGenerateRoute: appRouter.generateRoute,
          builder: (context, child) => ResponsiveShell(child: child!),
        ),
      ),
    );
  }
}
