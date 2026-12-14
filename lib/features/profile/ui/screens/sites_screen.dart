import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/feedback/fade_up.dart';
import 'package:hr/core/widgets/form/info_note.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/widgets/layout/screen_top_bar.dart';
import 'package:hr/core/widgets/status_chip.dart';
import 'package:hr/core/app_features/session_cubit/project_model.dart';
import 'package:hr/core/widgets/feedback/async_view.dart';
import 'package:hr/features/profile/logic/profile_cubit.dart';
import 'package:hr/features/profile/ui/widgets/mini_site_map.dart';

/// M20: assigned punch sites (`me/projects`, with distance from GPS).
class SitesScreen extends StatelessWidget {
  const SitesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = context.watch<ProfileCubit>().state;
    final sites = s.sites ?? const <ProjectModel>[];
    final cubit = context.read<ProfileCubit>();
    return Scaffold(
      body: ScreenBody(
        onRefresh: cubit.loadSites,
        children: [
          ScreenTopBar(
            title: l.mySites,
            trailing: StatusChip('${sites.length}', tone: ChipTone.navy),
          ),
          InfoNote(l.sitesNote),
          AsyncView(
            loading: s.loading || s.sites == null,
            error: s.error,
            empty: sites.isEmpty,
            onRetry: cubit.loadSites,
            builder: (_) => Column(
              children: [
                for (var i = 0; i < sites.length; i++)
                  FadeUp(
                    delay: Duration(milliseconds: i * 60),
                    child: _SiteCard(site: sites[i]),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SiteCard extends StatelessWidget {
  final ProjectModel site;

  const _SiteCard({required this.site});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AppCard(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(12.r),
      child: Row(
        children: [
          MiniSiteMap(active: site.inside == true),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(site.label(context.lang), style: AppTextStyle.font15W700),
                Padding(
                  padding: EdgeInsets.only(top: 2.h, bottom: 6.h),
                  child: Text(site.area ?? '', style: AppTextStyle.label),
                ),
                Wrap(
                  spacing: 4.w,
                  runSpacing: 4.h,
                  children: [
                    StatusChip(l.rangeLabel(l.metersShort(site.radius.round()))),
                    if (site.inside == true) StatusChip(l.insideNow, tone: ChipTone.green),
                    if (site.inside != true && site.distance != null)
                      StatusChip(l.distanceAway(_dist(context, site.distance!)), tone: ChipTone.blue),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String _dist(BuildContext context, double m) =>
    m >= 1000 ? context.l10n.kmShort((m / 1000).toStringAsFixed(1)) : context.l10n.metersShort(m.round());
