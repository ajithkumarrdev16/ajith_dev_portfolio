import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/contact_inquiry_entity.dart';
import '../../domain/usecases/submit_contact_inquiry_usecase.dart';
import 'contact_state.dart';

/// Orchestrates contact inquiry validation and Firestore submission.
class ContactCubit extends Cubit<ContactState> {
  ContactCubit({
    required this._submitInquiryUseCase,
  }) : super(const ContactInitial());

  final SubmitContactInquiryUseCase _submitInquiryUseCase;

  Future<void> submitInquiry({
    required String name,
    required String email,
    required String subject,
    required String message,
  }) async {
    emit(const ContactSubmitting());

    final failure = await _submitInquiryUseCase(
      ContactInquiryEntity(
        name: name,
        email: email,
        subject: subject,
        message: message,
      ),
    );

    if (failure == null) {
      emit(
        const ContactSuccess(
          message:
              'Thank you! Your message has been sent to Ajith Kumar R. He will reply soon.',
        ),
      );
      return;
    }

    if (failure is FirebaseFailure) {
      emit(
        ContactError(
          message: failure.message,
          isFirebaseUnconfigured: failure.isNotConfigured,
        ),
      );
      return;
    }

    emit(ContactError(message: failure.message));
  }

  void resetStatus() {
    if (state is! ContactInitial) {
      emit(const ContactInitial());
    }
  }
}
