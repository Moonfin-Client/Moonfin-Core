import 'dart:async';

import 'package:flutter/material.dart';

import '../../di/modules/server_module.dart';

class DownloadErrorListener extends StatefulWidget {
  const DownloadErrorListener({super.key, required this.child});

  final Widget child;

  @override
  State<DownloadErrorListener> createState() => _DownloadErrorListenerState();
}

class _DownloadErrorListenerState extends State<DownloadErrorListener> {
  late final StreamSubscription<String> _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = activeDownloadErrors.listen(_show);
  }

  void _show(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 5),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
