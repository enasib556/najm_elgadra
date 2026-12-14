import 'package:flutter/material.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/widgets/list/app_toggle.dart';
import 'package:hr/core/widgets/list/person_tile.dart';
import 'package:hr/features/rental/data/model/rental_worker.dart';

/// `.rw`: rental worker with present toggle; duplicates are tinted red.
class RentalWorkerTile extends StatelessWidget {
  final RentalWorker worker;
  final int days;

  /// Duplicate day inside the chosen range (from `RentalState.dupIn`).
  final String? dup;
  final VoidCallback onToggle;

  const RentalWorkerTile({super.key, required this.worker, required this.days, required this.onToggle, this.dup});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final pending = worker.pending;
    final d = dup;
    final locked = pending || d != null;
    final sub = d != null
        ? l.dupWarning(d)
        : pending
        ? '${worker.job} • ${l.rentalPending}'
        : (worker.present ? l.workerDays(worker.job, days) : worker.job);
    return PersonTile(
      initials: worker.initials,
      name: worker.name,
      subtitle: sub,
      avatarGradient: AppGradient.avatarRental,
      background: d != null ? AppColor.redPale : null,
      ring: d != null ? AppColor.redBorder : null,
      trailing: Opacity(
        opacity: pending ? .45 : 1,
        child: AppToggle(value: worker.present && !locked, onTap: onToggle),
      ),
    );
  }
}
