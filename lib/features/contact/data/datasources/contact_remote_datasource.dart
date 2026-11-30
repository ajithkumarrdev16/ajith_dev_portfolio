import '../../../../core/error/failures.dart';
import '../../../../core/services/email_relay_service.dart';
import '../../../../core/services/firebase_service.dart';
import '../models/contact_inquiry_model.dart';

/// Remote data source persisting inquiries to Cloud Firestore (when enabled)
/// and delivering email notifications directly to the portfolio owner's inbox.
abstract interface class ContactRemoteDataSource {
  Future<void> submitInquiry(ContactInquiryModel model);
}

class ContactRemoteDataSourceImpl implements ContactRemoteDataSource {
  ContactRemoteDataSourceImpl(
    this._firebaseService,
    this._emailRelayService, {
    Duration cooldown = const Duration(seconds: 30),
  }) : _cooldownDuration = cooldown;

  final FirebaseService _firebaseService;
  final EmailRelayService _emailRelayService;
  final Duration _cooldownDuration;
  DateTime? _lastSubmissionAt;

  static const String collectionName = 'portfolio_inquiries';

  @override
  Future<void> submitInquiry(ContactInquiryModel model) async {
    final now = DateTime.now();
    if (_lastSubmissionAt != null &&
        now.difference(_lastSubmissionAt!) < _cooldownDuration) {
      throw const ValidationFailure(
        'Please wait a few seconds before sending another inquiry.',
      );
    }

    var savedToFirestore = false;
    final firestore = _firebaseService.firestore;
    if (firestore != null) {
      try {
        await firestore
            .collection(collectionName)
            .add(model.toFirestoreJson())
            .timeout(const Duration(seconds: 6));
        savedToFirestore = true;
        await _firebaseService.logEvent('contact_form_submitted');
      } catch (error, stackTrace) {
        await _firebaseService.recordError(error, stackTrace);
      }
    }

    final emailed = await _emailRelayService.sendInquiryEmail(model);

    if (savedToFirestore || emailed) {
      _lastSubmissionAt = now;
      return;
    }

    throw const FirebaseFailure(
      'Unable to deliver your message automatically right now. Please send directly via your email app.',
      isNotConfigured: true,
    );
  }
}
