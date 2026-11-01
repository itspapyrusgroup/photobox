sealed class Failure {
  Failure(this.message);

  final String message;

  @override
  String toString() => 'Failure(message: $message)';
}

class AppFailure extends Failure {
  AppFailure([super.message = 'Sorry, an unexpected error occurred!']);

  @override
  String toString() => 'AppFailure(message: $message)';
}

class ParsingFailure extends Failure {
  ParsingFailure([super.message = 'Failed to parse data!']);

  @override
  String toString() => 'ParsingFailure(message: $message)';
}

class NetworkFailure extends Failure {
  NetworkFailure([super.message = 'Failed to connect to the network!']);

  @override
  String toString() => 'NetworkFailure(message: $message)';
}

class ServerFailure extends Failure {
  ServerFailure([super.message = 'Failed to connect to the server!']);

  @override
  String toString() => 'ServerFailure(message: $message)';
}
