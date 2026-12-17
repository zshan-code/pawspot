import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/foundation.dart';

/// Drift's WebAssembly SQLite, served from the `web/` folder.
///
/// The worker and `sqlite3.wasm` are bundled from the matching drift release.
/// Browsers fall back through OPFS, IndexedDB and finally in-memory storage
/// depending on the features they expose.
QueryExecutor openPawspotDatabase() {
  return driftDatabase(
    name: 'pawspot',
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
      onResult: (result) {
        debugPrint(
          'Pawspot web database: ${result.chosenImplementation.name}'
          '${result.missingFeatures.isEmpty ? '' : ' '
                    '(missing: ${result.missingFeatures.join(', ')})'}',
        );
      },
    ),
  );
}
