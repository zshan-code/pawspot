import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

/// Native SQLite, stored in the app documents directory.
///
/// This file is only compiled for Android, iOS and desktop, so mobile keeps
/// exactly the same native database path and behaviour as before.
QueryExecutor openPawspotDatabase() {
  return driftDatabase(name: 'pawspot');
}
