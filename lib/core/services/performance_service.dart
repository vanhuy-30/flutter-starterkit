import 'package:firebase_performance/firebase_performance.dart';

/// Measures how long parts of the app take, with Firebase Performance.
class PerformanceService {
  final FirebasePerformance _performance = FirebasePerformance.instance;

  /// Starts a trace. Call [Trace.stop] when the work is done.
  Future<Trace> startTrace(
    String name, {
    Map<String, String> attributes = const {},
  }) async {
    final trace = _performance.newTrace(name);
    await trace.start();
    attributes.forEach(trace.putAttribute);
    return trace;
  }

  /// Runs [operation] and records its duration as the trace [name].
  Future<T> measure<T>(
    String name,
    Future<T> Function() operation, {
    Map<String, String> attributes = const {},
  }) async {
    final trace = await startTrace(name, attributes: attributes);
    try {
      return await operation();
    } finally {
      await trace.stop();
    }
  }
}
