// Taken from: https://docs.flutter.dev/cookbook/testing/integration/profiling

import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:integration_test/integration_test_driver.dart';

Future<void> main() {
  return integrationDriver(
    writeResponseOnFailure: true,
    responseDataCallback: (data) async {
      final captures = data?['screen_captures'] as List<dynamic>? ?? const <dynamic>[];
      final output = Directory('coverage/images');
      await output.create(recursive: true);
      for (final value in captures) {
        final capture = value as Map<String, dynamic>;
        final name = (capture['name'] as String).replaceAll(RegExp(r'[^A-Za-z0-9_.-]'), '_');
        final bytes = (capture['bytes'] as List<dynamic>).cast<int>();
        await File(path.join(output.path, '$name.png')).writeAsBytes(bytes);
      }
      await writeResponseData(data, destinationDirectory: 'coverage');
    },
  );
}
