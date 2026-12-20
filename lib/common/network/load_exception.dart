sealed class LoadException implements Exception {
  const LoadException();
}

final class ConnectionLoadException extends LoadException {
  const ConnectionLoadException();
}

final class TimeoutLoadException extends LoadException {
  const TimeoutLoadException();
}

final class HttpLoadException extends LoadException {
  const HttpLoadException(this.statusCode);
  final int? statusCode;
}

final class InvalidDataLoadException extends LoadException {
  const InvalidDataLoadException();
}

final class CancelledLoadException extends LoadException {
  const CancelledLoadException();
}
