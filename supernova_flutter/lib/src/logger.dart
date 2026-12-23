import 'package:debug_overlay/debug_overlay.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:supernova/supernova.dart';

final logs = LogCollection(onlyStoreLogsInDebugMode: false);

void initLogging() {
  logListeners = [
    // Don't log to Android's system log in production because that can be read
    // by other apps.
    if (isInDebugMode || defaultTargetPlatform != .android)
      (record) => printLogPretty(record, debugPrint),
  ];

  DebugOverlay.appendTool(LogsDebugTool(logs));

  logListeners.add((it) {
    // We can't add logs during the build phase in case the debug overlay is
    // currently open.
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) => logs.add(it.toDebugOverlayLog()),
    );
  });
}

extension LogRecordToDebugOverlayLog on LogRecord {
  Log toDebugOverlayLog() => Log(
    level: _toDiagnosticLevel(level),
    timestamp: instant.asCoreDateTimeInLocalZone,
    message: message,
    error: data,
    stackTrace: stackTrace,
  );
}

DiagnosticLevel _toDiagnosticLevel(LogLevel level) => switch (level) {
  .wtf => .error,
  .error => .error,
  .warning => .warning,
  .info => .info,
  .config => .info,
  .debug => .debug,
  .trace => .fine,
};
