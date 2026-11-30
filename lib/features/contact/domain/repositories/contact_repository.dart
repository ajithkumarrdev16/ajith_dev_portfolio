import '../../../../core/error/failures.dart';
import '../entities/contact_inquiry_entity.dart';

/// Repository contract for persisting contact inquiries.
abstract interface class ContactRepository {
  /// Returns `null` on success or a typed [Failure] if submission fails.
  Future<Failure?> submitInquiry(ContactInquiryEntity inquiry);
}
