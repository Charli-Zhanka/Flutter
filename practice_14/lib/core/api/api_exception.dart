/// The whole error vocabulary of the data layer.
sealed class ApiException implements Exception {
  const ApiException();
}

final class NoConnectionException extends ApiException {
  const NoConnectionException();
  @override
  String toString() => 'No connection';
}

final class NotFoundException extends ApiException {
  const NotFoundException();
  @override
  String toString() => 'Not found';
}

final class ServerException extends ApiException {
  const ServerException(this.statusCode);
  final int statusCode;
  @override
  String toString() => 'Server error $statusCode';
}

final class BadResponseException extends ApiException {
  const BadResponseException(this.message);
  final String message;
  @override
  String toString() => 'Bad response: $message';
}