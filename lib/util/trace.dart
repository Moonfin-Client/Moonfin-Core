import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

// Sections for DevTools and Perfetto. Release builds skip them.
//
// Use short, fixed names such as `mf.home.rowMove`, and never put titles, IDs
// or addresses in them. Android system traces, which Perfetto records, leave
// out arguments and instant events, so these don't take arguments, and a
// marker is a short section instead.

/// Runs [body] inside a section called [name]. [body] can't be async.
T traceSync<T>(String name, T Function() body) =>
    kReleaseMode ? body() : Timeline.timeSync(name, body);

/// Starts a section that can stay open across frames or an `await`. Call
/// `finish` on the result to end it. Null in release builds.
TimelineTask? traceStart(String name) =>
    kReleaseMode ? null : (TimelineTask()..start(name));

/// Runs async [body] inside a section that ends when its future does.
Future<T> traceAsync<T>(String name, Future<T> Function() body) {
  if (kReleaseMode) return body();
  final task = TimelineTask()..start(name);
  return body().whenComplete(task.finish);
}

/// Runs a section from now until the next frame has been built, laid out and
/// painted. Call it just before a change that schedules that frame.
void traceNextFrame(String name) {
  if (kReleaseMode) return;
  final task = TimelineTask()..start(name);
  SchedulerBinding.instance.addPostFrameCallback((_) => task.finish());
}
