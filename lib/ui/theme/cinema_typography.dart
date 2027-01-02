import 'package:flutter/material.dart';

final _hanTitle = RegExp(
  r'[\u3400-\u4dbf\u4e00-\u9fff\uf900-\ufaff\u{20000}-\u{323af}]',
  unicode: true,
);

/// Call only for Cinema titles; mixed Han/Latin titles use the Han measure.
TextStyle? cinemaTitleStyle(TextStyle? base, String title) {
  final han = _hanTitle.hasMatch(title);
  return base?.copyWith(
    fontWeight: FontWeight.w600,
    fontSize: base.fontSize == null ? null : base.fontSize! * (han ? 0.92 : 1),
    letterSpacing: han ? 0 : -0.6,
    height: han ? 1.22 : 1.08,
  );
}
