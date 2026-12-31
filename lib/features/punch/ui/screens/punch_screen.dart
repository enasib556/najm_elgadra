import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/features/punch/logic/punch_cubit/punch_cubit.dart';
import 'package:hr/features/punch/logic/punch_cubit/punch_state.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/features/punch/ui/widgets/punch_confirm.dart';
import 'package:hr/features/punch/ui/widgets/map/punch_map.dart';
import 'package:hr/features/punch/ui/widgets/map_top_bar.dart';
import 'package:hr/features/punch/ui/widgets/punch_sheet.dart';

/// M06–M10: live map + location checks before punching in/out.
class PunchScreen extends StatefulWidget {
  const PunchScreen({super.key});

  @override
  State<PunchScreen> createState() => _PunchScreenState();
}

class _PunchScreenState extends State<PunchScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _motion = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  );
  late final Animation<double> _curve = CurvedAnimation(parent: _motion, curve: const Cubic(.45, .05, .3, 1));
  Timer? _delay;

  /// Marker + distance animate in once the real location is resolved.
  void _onResolved() {
    _delay?.cancel();
    _motion.value = 0;
    _delay = Timer(const Duration(milliseconds: 200), () {
      if (mounted) _motion.forward(from: 0);
    });
  }

  @override
  void dispose() {
    _delay?.cancel();
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PunchCubit, PunchState>(
      listenWhen: (a, b) => a.run != b.run || a.status != b.status,
      listener: (context, s) {
        if (s.status == PunchStatus.done) {
          showPunchDone(context, s);
        } else if (s.status == PunchStatus.blocked && s.message != null && s.run > 0) {
          if (s.ctx?.allowed == false && s.code != s.ctx?.blockedCode) AppToast.show(context, s.message!);
        } else if (s.status == PunchStatus.ready && s.message != null) {
          AppToast.show(context, s.message!); // not sent: no connection
        }
        if (s.status.index < PunchStatus.ready.index) _motion.value = 0;
        if (s.status == PunchStatus.ready || s.status == PunchStatus.outside || s.status == PunchStatus.blocked) {
          if (_motion.value == 0) _onResolved();
        }
      },
      builder: (context, state) => Scaffold(
        backgroundColor: AppColor.mapBg,
        body: Stack(
          children: [
            Positioned.fill(
              child: PunchMap(motion: _curve, state: state),
            ),
            PositionedDirectional(
              top: 0,
              start: 0,
              end: 0,
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(18.w, 8.h, 18.w, 0),
                  child: MapTopBar(onRecenter: context.read<PunchCubit>().start),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: PunchSheet(state: state, motion: _curve),
            ),
          ],
        ),
      ),
    );
  }
}
