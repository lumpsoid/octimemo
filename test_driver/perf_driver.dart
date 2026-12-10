import 'package:integration_test/integration_test_driver.dart';

/// Host side of `integration_test/notes_perf_test.dart`: writes the numbers
/// the device reports to `build/perf/notes_perf.json`.
Future<void> main() => integrationDriver(
      responseDataCallback: (data) => writeResponseData(
        data,
        testOutputFilename: 'notes_perf',
        destinationDirectory: 'build/perf',
      ),
    );
