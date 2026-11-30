import 'package:equatable/equatable.dart';

/// Base failure type returned across repository boundaries.
sealed class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

/// Failure raised when a Firebase operation is unavailable or fails.
final class FirebaseFailure extends Failure {
  const FirebaseFailure(super.message, {this.isNotConfigured = false});

  final bool isNotConfigured;

  @override
  List<Object?> get props => [message, isNotConfigured];
}

/// Failure raised for invalid user input.
final class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

/// Failure raised when launching an external URL, email, or dialer fails.
final class LaunchFailure extends Failure {
  const LaunchFailure(super.message);
}
