import 'package:flutter/material.dart';

class AppOverlay {
  static final AppOverlay _instance = AppOverlay._internal();
  factory AppOverlay() => _instance;
  AppOverlay._internal();

  OverlayEntry? _entry;

  bool get isVisible => _entry != null;

  void show(BuildContext context, Widget child) {
    if (_entry != null) return;

    _entry = OverlayEntry(builder: (_) => child);

    Overlay.of(context, rootOverlay: false).insert(_entry!);
  }

  void hide() {
    _entry?.remove();
    _entry = null;
  }
}
