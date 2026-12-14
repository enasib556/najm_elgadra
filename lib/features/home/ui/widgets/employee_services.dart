import 'package:flutter/material.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/home/service_tile.dart';
import 'package:hr/core/widgets/home/tile_grid.dart';
import 'package:hr/nav/go_to_tab.dart';
import 'package:hr/nav/nav_tab.dart';

/// Employee "services" tiles.
class EmployeeServices extends StatelessWidget {
  const EmployeeServices({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return TileGrid(
      children: [
        ServiceTile(
          icon: AssetsManager.calendar,
          iconColor: AppColor.blue,
          iconBackground: AppColor.bluePale,
          title: l.tileRecord,
          subtitle: l.tileRecordSub,
          onTap: () => goToTab(context, NavTab.record),
        ),
        ServiceTile(
          icon: AssetsManager.clock,
          iconColor: AppColor.purple,
          iconBackground: AppColor.purplePale,
          title: l.tileSchedule,
          subtitle: l.tileScheduleSub,
          onTap: () => context.pushNamed(Routes.scheduleScreen),
        ),
        ServiceTile(
          icon: AssetsManager.docLines,
          iconColor: AppColor.amber,
          iconBackground: AppColor.amberPale,
          title: l.tileRequests,
          subtitle: l.tileRequestsSub,
          onTap: () => goToTab(context, NavTab.requests),
        ),
        ServiceTile(
          icon: AssetsManager.user,
          iconColor: AppColor.green,
          iconBackground: AppColor.greenPale,
          title: l.tileProfile,
          subtitle: l.tileProfileSub,
          onTap: () => goToTab(context, NavTab.profile),
        ),
        ServiceTile(
          icon: AssetsManager.mail,
          iconColor: AppColor.amber,
          iconBackground: AppColor.amberPale,
          title: l.tileInbox,
          subtitle: l.tileInboxSub,
          onTap: () => context.pushNamed(Routes.inboxScreen),
        ),
      ],
    );
  }
}
