import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/home/service_tile.dart';
import 'package:hr/core/widgets/home/tile_grid.dart';
import 'package:hr/nav/go_to_tab.dart';
import 'package:hr/nav/nav_tab.dart';

/// Supervisor tiles: one per owner-granted permission, plus requests and messages.
class SupervisorActions extends StatelessWidget {
  const SupervisorActions({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final user = context.watch<SessionCubit>().state.user;
    bool can(String p) => user?.can(p) ?? false;
    ServiceTile tile(String icon, Color fg, Color bg, String t, String s, VoidCallback onTap) =>
        ServiceTile(icon: icon, iconColor: fg, iconBackground: bg, title: t, subtitle: s, onTap: onTap);
    VoidCallback push(String r, [String? title]) =>
        () => context.pushNamed(r, arguments: title);
    return TileGrid(
      children: [
        if (can('attendance:create'))
          tile(
            AssetsManager.fingerprint,
            AppColor.red,
            AppColor.redPale,
            l.tileManual,
            l.tileManualSub,
            push(Routes.manualScreen),
          ),
        if (can('extras:create') || can('overtime:create'))
          tile(
            AssetsManager.starOutline,
            AppColor.amber,
            AppColor.amberPale,
            l.tileExtras,
            l.tileExtrasSub,
            push(Routes.extrasScreen),
          ),
        if (can('rental_attendance:create'))
          tile(
            AssetsManager.rental,
            AppColor.blue,
            AppColor.bluePale,
            l.tileRental,
            l.tileRentalSub,
            push(Routes.rentalScreen),
          ),
        if (can('rental_workers:create'))
          tile(
            AssetsManager.pauseCircle,
            AppColor.red,
            AppColor.redPale,
            l.tileStop,
            l.tileStopSub,
            push(Routes.stopRentalScreen),
          ),
        if (can('rental_workers:create'))
          tile(
            AssetsManager.rental,
            AppColor.green,
            AppColor.greenPale,
            l.tileAddRental,
            l.tileAddRentalSub,
            push(Routes.addRentalScreen),
          ),
        if (can('safety:create'))
          tile(
            AssetsManager.hardhat,
            AppColor.gold,
            AppColor.amberPale,
            l.tileSafety,
            l.tileSafetyWorkersSub,
            push(Routes.safetyScreen),
          ),
        tile(
          AssetsManager.docLines,
          AppColor.navyText,
          AppColor.greyPale,
          l.requestsTitle,
          l.tileMyRequestsSub,
          () => goToTab(context, NavTab.requests),
        ),
        tile(
          AssetsManager.mail,
          AppColor.amber,
          AppColor.amberPale,
          l.tileMessages,
          l.tileMessagesSub,
          push(Routes.inboxScreen),
        ),
      ],
    );
  }
}
