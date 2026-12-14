import 'package:flutter/material.dart';

enum SuccessBadge { check, clock }

/// Content of a full-screen success overlay (`.succ`).
class SuccessData {
  final SuccessBadge badge;
  final Color badgeColor;
  final String title;
  final String? bigText;
  final String? subtitle;
  final List<SuccessRow> rows;
  final String buttonLabel;
  final bool confetti;

  const SuccessData({
    required this.badge,
    required this.badgeColor,
    required this.title,
    required this.rows,
    required this.buttonLabel,
    this.bigText,
    this.subtitle,
    this.confetti = false,
  });
}

class SuccessRow {
  final String label;
  final String value;
  final Color? valueColor;

  const SuccessRow(this.label, this.value, {this.valueColor});
}
