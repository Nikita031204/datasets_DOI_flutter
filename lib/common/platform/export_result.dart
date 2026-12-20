sealed class ExportResult {
  const ExportResult();
}

final class ExportSaved extends ExportResult {
  const ExportSaved(this.path);
  final String path;
}

final class ExportDownloaded extends ExportResult {
  const ExportDownloaded();
}

final class ExportUnsupported extends ExportResult {
  const ExportUnsupported();
}

final class ExportFailed extends ExportResult {
  const ExportFailed();
}
