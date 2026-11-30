import 'package:equatable/equatable.dart';

/// Submission lifecycle states for the Contact inquiry form.
sealed class ContactState extends Equatable {
  const ContactState();

  @override
  List<Object?> get props => [];
}

final class ContactInitial extends ContactState {
  const ContactInitial();
}

final class ContactSubmitting extends ContactState {
  const ContactSubmitting();
}

final class ContactSuccess extends ContactState {
  const ContactSuccess({
    required this.message,
  });

  final String message;

  @override
  List<Object?> get props => [message];
}

final class ContactError extends ContactState {
  const ContactError({
    required this.message,
    this.isFirebaseUnconfigured = false,
  });

  final String message;
  final bool isFirebaseUnconfigured;

  @override
  List<Object?> get props => [message, isFirebaseUnconfigured];
}
