import '../../../../core/error/failures.dart';
import '../../domain/entities/contact_inquiry_entity.dart';
import '../../domain/repositories/contact_repository.dart';
import '../datasources/contact_remote_datasource.dart';
import '../models/contact_inquiry_model.dart';

/// Repository implementation mapping remote Firestore exceptions into [Failure].
class ContactRepositoryImpl implements ContactRepository {
  const ContactRepositoryImpl(this._remoteDataSource);

  final ContactRemoteDataSource _remoteDataSource;

  @override
  Future<Failure?> submitInquiry(ContactInquiryEntity inquiry) async {
    try {
      await _remoteDataSource.submitInquiry(
        ContactInquiryModel.fromEntity(inquiry),
      );
      return null;
    } on Failure catch (failure) {
      return failure;
    } catch (_) {
      return const FirebaseFailure(
        'Unexpected error while sending your message.',
      );
    }
  }
}
