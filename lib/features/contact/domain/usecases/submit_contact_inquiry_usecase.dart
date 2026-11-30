import '../../../../core/error/failures.dart';
import '../../../../core/utils/input_validators.dart';
import '../entities/contact_inquiry_entity.dart';
import '../repositories/contact_repository.dart';

/// Validates and submits a contact inquiry through [ContactRepository].
class SubmitContactInquiryUseCase {
  const SubmitContactInquiryUseCase(this._repository);

  final ContactRepository _repository;

  Future<Failure?> call(ContactInquiryEntity inquiry) async {
    final nameError = InputValidators.validateName(inquiry.name);
    if (nameError != null) return ValidationFailure(nameError);

    final emailError = InputValidators.validateEmail(inquiry.email);
    if (emailError != null) return ValidationFailure(emailError);

    final subjectError = InputValidators.validateSubject(inquiry.subject);
    if (subjectError != null) return ValidationFailure(subjectError);

    final messageError = InputValidators.validateMessage(inquiry.message);
    if (messageError != null) return ValidationFailure(messageError);

    return _repository.submitInquiry(
      ContactInquiryEntity(
        name: inquiry.name.trim(),
        email: inquiry.email.trim(),
        subject: inquiry.subject.trim(),
        message: inquiry.message.trim(),
      ),
    );
  }
}
