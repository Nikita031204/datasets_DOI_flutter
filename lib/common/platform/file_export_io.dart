import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'export_result.dart';

Future<ExportResult> exportFile(String contents) async {
  try {
    final directory = await getApplicationDocumentsDirectory();
    final file = File(
      '${directory.path}${Platform.pathSeparator}doi-favorites-${DateTime.now().millisecondsSinceEpoch}.json',
    );
    await file.writeAsString(contents, flush: true);
    return ExportSaved(file.path);
  } on UnsupportedError {
    return const ExportUnsupported();
  } on Object {
    return const ExportFailed();
  }
}
