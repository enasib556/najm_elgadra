import 'package:flutter/material.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/home/service_tile.dart';
import 'package:hr/core/widgets/home/tile_grid.dart';
import 'package:hr/nav/go_to_tab.dart';
import 'package:hr/nav/nav_tab.dart';

/// Engineer "quick actions" tiles.
class EngineerActions extends StatelessWidget {
  const EngineerActions({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    VoidCallback push(String r, [String? title]) =>
        () => context.pushNamed(r, arguments: title);
    ServiceTile tile(String icon, Color fg, Color bg, String t, String s, VoidCallback onTap) =>
        ServiceTile(icon: icon, iconColor: fg, iconBackground: bg, title: t, subtitle: s, onTap: onTap);
    return TileGrid(
      children: [
        tile(
          AssetsManager.fingerprint,
          AppColor.red,
          AppColor.redPale,
          l.tileManual,
          l.tileManualSub,
          push(Routes.manualScreen),
        ),
        tile(
          AssetsManager.starOutline,
          AppColor.amber,
          AppColor.amberPale,
          l.tileExtras,
          l.tileExtrasSub,
          push(Routes.extrasScreen),
        ),
        tile(
          AssetsManager.rental,
          AppColor.blue,
          AppColor.bluePale,
          l.tileRental,
          l.tileRentalSub,
          push(Routes.rentalScreen),
        ),
        tile(
          AssetsManager.pauseCircle,
          AppColor.red,
          AppColor.redPale,
          l.tileStop,
          l.tileStopSub,
          push(Routes.stopRentalScreen),
        ),
        tile(
          AssetsManager.rental,
          AppColor.green,
          AppColor.greenPale,
          l.tileAddRental,
          l.tileAddRentalSub,
          push(Routes.addRentalScreen),
        ),
        tile(
          AssetsManager.team,
          AppColor.green,
          AppColor.greenPale,
          l.teamTitle,
          l.tileTeamSub,
          () => goToTab(context, NavTab.team),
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
          AssetsManager.hardhat,
          AppColor.gold,
          AppColor.amberPale,
          l.tileSafety,
          l.tileSafetySub,
          push(Routes.safetyScreen),
        ),
        tile(
          AssetsManager.wrench,
          AppColor.blue,
          AppColor.bluePale,
          l.tileEquip,
          l.tileEquipSub,
          push(Routes.equipmentScreen),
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
