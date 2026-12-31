import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/services/camera_service.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/widgets/form/attach_box.dart';
import 'package:hr/core/widgets/form/option_sheet.dart';

/// Attach box for one or more photos (up to [max], none required), each with a remove ×.
class AttachField extends StatelessWidget {
  static const max = 5;

  final String label;
  final List<XFile> files;
  final bool highlight;
  final ValueChanged<List<XFile>> onChanged;

  const AttachField({
    super.key,
    required this.label,
    required this.files,
    required this.onChanged,
    this.highlight = false,
  });

  Future<void> _pick(BuildContext context) async {
    final l = context.l10n;
    final i = await pickOption(context, title: label, options: [l.fromCamera, l.fromGallery]);
    if (i == null || !context.mounted) return;
    final left = max - files.length;
    final List<XFile> picked;
    if (i == 0) {
      final photo = await CameraService.takePhoto(context);
      picked = [?photo];
    } else {
      picked = await ImagePicker().pickMultiImage(maxWidth: 1280, imageQuality: 65, limit: left > 1 ? left : null);
    }
    if (picked.isNotEmpty) onChanged([...files, ...picked].take(max).toList());
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (files.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(bottom: 10.h),
            child: Wrap(spacing: 8.w, runSpacing: 8.h, children: [for (final f in files) _thumb(f)]),
          ),
        if (files.length < max)
          AttachBox(
            label: files.isEmpty ? label : l.addAnotherPhoto,
            highlight: highlight && files.isEmpty,
            onTap: () => _pick(context),
          ),
      ],
    );
  }

  Widget _thumb(XFile f) => Stack(
    clipBehavior: Clip.none,
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: Image.file(File(f.path), width: 64.r, height: 64.r, fit: BoxFit.cover),
      ),
      PositionedDirectional(
        top: -6.r,
        end: -6.r,
        child: GestureDetector(
          onTap: () => onChanged([...files]..remove(f)),
          child: Container(
            padding: EdgeInsets.all(3.r),
            decoration: BoxDecoration(color: AppColor.red, shape: BoxShape.circle),
            child: Icon(Icons.close_rounded, size: 14.r, color: AppColor.white),
          ),
        ),
      ),
    ],
  );
}
