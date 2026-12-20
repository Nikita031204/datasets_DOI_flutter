import 'dart:convert';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

import 'export_result.dart';

Future<ExportResult> exportFile(String contents) async {
  try {
    final blob = web.Blob(
      [Uint8List.fromList(utf8.encode(contents)).toJS].toJS,
      web.BlobPropertyBag(type: 'application/json;charset=utf-8'),
    );
    final url = web.URL.createObjectURL(blob);
    final anchor = web.HTMLAnchorElement()
      ..href = url
      ..download = 'doi-favorites.json';
    web.document.body!.append(anchor);
    anchor.click();
    anchor.remove();
    Future<void>.delayed(
      const Duration(seconds: 5),
      () => web.URL.revokeObjectURL(url),
    );
    return const ExportDownloaded();
  } on Object {
    return const ExportFailed();
  }
}
