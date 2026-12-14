import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/core/widgets/feedback/approval_card.dart';
import 'package:hr/core/widgets/feedback/async_view.dart';
import 'package:hr/core/widgets/form/app_text_field.dart';
import 'package:hr/core/widgets/form/choice_chips.dart';
import 'package:hr/core/widgets/form/date_box.dart';
import 'package:hr/core/widgets/form/field_label.dart';
import 'package:hr/core/widgets/form/info_note.dart';
import 'package:hr/core/widgets/form/option_sheet.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/widgets/layout/screen_top_bar.dart';
import 'package:hr/core/widgets/list/person_tile.dart';
import 'package:hr/features/rental/data/rental_repo.dart';
import 'package:hr/features/rental/logic/stop_cubit/stop_cubit.dart';

/// M40: request to stop a rental worker.
class StopRentalScreen extends StatelessWidget {
  const StopRentalScreen({super.key});

  Future<void> _pickWorker(BuildContext context, StopState s) async {
    final cubit = context.read<StopCubit>();
    final i = await pickOption(
      context,
      title: context.l10n.workerLabel,
      options: [for (final w in s.workers) '${w.name} • ${w.job}'],
      selected: s.worker,
      search: true,
    );
    if (i != null) cubit.pick(i);
  }

  Future<void> _send(BuildContext context) async {
    final cubit = context.read<StopCubit>();
    final msg = context.l10n.stopSentToast(cubit.state.picked!.name);
    final r = await cubit.submit();
    if (!context.mounted) return;
    r.when(
      // The toast lives in the root overlay, so it survives the pop. (The old
      // code looked the overlay up from the navigator's own context, which
      // has none above it, and threw after the request was already saved.)
      success: (_) {
        AppToast.show(context, msg, success: true);
        context.pop();
      },
      failure: (f) => AppToast.show(context, f.getAllError()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final now = DateTime.now();
    return BlocProvider(
      create: (_) => StopCubit(getIt<RentalRepo>())..load(),
      child: BlocBuilder<StopCubit, StopState>(
        builder: (context, s) {
          final cubit = context.read<StopCubit>();
          final w = s.picked;
          return Scaffold(
            body: ScreenBody(
              children: [
                ScreenTopBar(title: l.tileStop),
                FieldLabel(
                  label: l.workerLabel,
                  child: AsyncView(
                    loading: s.loading,
                    error: s.error,
                    empty: s.workers.isEmpty,
                    onRetry: cubit.load,
                    builder: (_) => GestureDetector(
                      onTap: () => _pickWorker(context, s),
                      child: PersonTile(
                        initials: w?.initials ?? '؟',
                        name: w?.name ?? l.workerLabel,
                        subtitle: w == null ? '' : '${w.job}${w.since == null ? '' : ' • ${w.since}'}',
                        avatarGradient: AppGradient.avatarRental,
                        ring: AppColor.line,
                        trailing: AppIcon(AssetsManager.chevronDown, size: 16, color: AppColor.navyText),
                      ),
                    ),
                  ),
                ),
                FieldLabel(
                  label: l.stopDate,
                  child: DateBox(
                    value: s.date,
                    first: now.subtract(const Duration(days: 7)),
                    last: now.add(const Duration(days: 60)),
                    onChanged: cubit.setDate,
                  ),
                ),
                FieldLabel(
                  label: l.stopReason,
                  child: ChoiceChips(
                    options: [l.stNoNeed, l.stWorkerRequest, l.stDiscipline],
                    selected: s.reason,
                    onChanged: cubit.setReason,
                  ),
                ),
                FieldLabel(
                  child: AppTextField(hint: l.notesOptional, onChanged: cubit.setNotes),
                ),
                InfoNote(l.stopNote, tone: NoteTone.amber),
                ApprovalCard(title: l.approvalPath, labels: [l.stepYou, l.stepProjectManager, l.stepOwnerShort]),
                CustomButton(
                  label: l.sendStop,
                  variant: ButtonVariant.red,
                  loading: s.sending,
                  onPressed: s.canSend ? () => _send(context) : null,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
