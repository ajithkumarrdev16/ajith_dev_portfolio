import 'package:equatable/equatable.dart';

/// Domain entity representing a contact inquiry submitted from the portfolio.
class ContactInquiryEntity extends Equatable {
  const ContactInquiryEntity({
    required this.name,
    required this.email,
    required this.subject,
    required this.message,
  });

  final String name;
  final String email;
  final String subject;
  final String message;

  @override
  List<Object?> get props => [name, email, subject, message];
}
