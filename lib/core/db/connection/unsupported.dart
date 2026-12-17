import 'package:drift/drift.dart';

/// No database implementation is available on this platform.
QueryExecutor openPawspotDatabase() {
  throw UnsupportedError('Pawspot has no database implementation here.');
}
