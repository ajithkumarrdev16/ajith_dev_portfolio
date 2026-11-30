import 'package:ajith_dev_portfolio/core/error/failures.dart';
import 'package:ajith_dev_portfolio/features/contact/domain/entities/contact_inquiry_entity.dart';
import 'package:ajith_dev_portfolio/features/contact/domain/repositories/contact_repository.dart';
import 'package:ajith_dev_portfolio/features/contact/domain/usecases/submit_contact_inquiry_usecase.dart';
import 'package:ajith_dev_portfolio/features/contact/presentation/cubit/contact_cubit.dart';
import 'package:ajith_dev_portfolio/features/contact/presentation/cubit/contact_state.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockContactRepository extends Mock implements ContactRepository {}

void main() {
  late _MockContactRepository repository;
  late SubmitContactInquiryUseCase useCase;

  setUpAll(() {
    registerFallbackValue(
      const ContactInquiryEntity(
        name: 'Test',
        email: 'test@example.com',
        subject: 'Hello',
        message: 'Sample message body.',
      ),
    );
  });

  setUp(() {
    repository = _MockContactRepository();
    useCase = SubmitContactInquiryUseCase(repository);
  });

  group('ContactCubit', () {
    blocTest<ContactCubit, ContactState>(
      'emits ContactSuccess when repository saves inquiry cleanly',
      build: () {
        when(() => repository.submitInquiry(any()))
            .thenAnswer((_) async => null);
        return ContactCubit(submitInquiryUseCase: useCase);
      },
      act: (cubit) => cubit.submitInquiry(
        name: 'Recruiter',
        email: 'recruiter@tech.com',
        subject: 'Flutter Senior Role',
        message: 'We would love to schedule a technical interview.',
      ),
      expect: () => [
        const ContactSubmitting(),
        isA<ContactSuccess>(),
      ],
    );

    blocTest<ContactCubit, ContactState>(
      'emits ContactError with isFirebaseUnconfigured when Firebase is not set up',
      build: () {
        when(() => repository.submitInquiry(any())).thenAnswer(
          (_) async => const FirebaseFailure(
            'Not configured',
            isNotConfigured: true,
          ),
        );
        return ContactCubit(submitInquiryUseCase: useCase);
      },
      act: (cubit) => cubit.submitInquiry(
        name: 'Recruiter',
        email: 'recruiter@tech.com',
        subject: 'Flutter Role',
        message: 'Please share your availability for a quick call.',
      ),
      expect: () => [
        const ContactSubmitting(),
        const ContactError(
          message: 'Not configured',
          isFirebaseUnconfigured: true,
        ),
      ],
    );

    blocTest<ContactCubit, ContactState>(
      'emits ValidationFailure error without calling repository on invalid email',
      build: () => ContactCubit(submitInquiryUseCase: useCase),
      act: (cubit) => cubit.submitInquiry(
        name: 'Recruiter',
        email: 'invalid',
        subject: 'Flutter Role',
        message: 'Valid length inquiry message here.',
      ),
      expect: () => [
        const ContactSubmitting(),
        const ContactError(message: 'Please enter a valid email address.'),
      ],
      verify: (_) {
        verifyNever(() => repository.submitInquiry(any()));
      },
    );
  });
}
