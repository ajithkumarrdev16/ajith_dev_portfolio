import 'dart:convert';

import 'package:ajith_dev_portfolio/core/error/failures.dart';
import 'package:ajith_dev_portfolio/core/services/email_relay_service.dart';
import 'package:ajith_dev_portfolio/core/services/firebase_service.dart';
import 'package:ajith_dev_portfolio/features/contact/data/datasources/contact_remote_datasource.dart';
import 'package:ajith_dev_portfolio/features/contact/data/models/contact_inquiry_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  const sampleInquiry = ContactInquiryModel(
    name: 'Recruiter Name',
    email: 'recruiter@example.com',
    subject: 'Flutter Senior Role',
    message: 'We would love to connect regarding a Flutter Developer role.',
  );

  group('EmailRelayService & ContactRemoteDataSourceImpl', () {
    test('delivers inquiry payload to owner email relay cleanly', () async {
      late Map<String, dynamic> capturedBody;
      late Uri capturedUri;

      final mockClient = MockClient((request) async {
        capturedUri = request.url;
        capturedBody = jsonDecode(request.body) as Map<String, dynamic>;
        return http.Response('{"success": "true"}', 200);
      });

      final relay = EmailRelayService(httpClient: mockClient);
      final dataSource = ContactRemoteDataSourceImpl(
        FirebaseService(httpClient: mockClient),
        relay,
      );

      await dataSource.submitInquiry(sampleInquiry);

      expect(
        capturedUri.toString(),
        'https://formsubmit.co/ajax/ajithkumar.rdev16@gmail.com',
      );
      expect(capturedBody['name'], 'Recruiter Name');
      expect(capturedBody['_replyto'], 'recruiter@example.com');
      expect(capturedBody['_subject'], '[Portfolio Inquiry] Flutter Senior Role');
    });

    test('enforces spam cooldown on consecutive rapid submissions', () async {
      final mockClient = MockClient((request) async {
        return http.Response('{"success": "true"}', 200);
      });

      final dataSource = ContactRemoteDataSourceImpl(
        FirebaseService(httpClient: mockClient),
        EmailRelayService(httpClient: mockClient),
        cooldown: const Duration(seconds: 30),
      );

      await dataSource.submitInquiry(sampleInquiry);

      expect(
        () => dataSource.submitInquiry(sampleInquiry),
        throwsA(isA<ValidationFailure>()),
      );
    });

    test('throws FirebaseFailure fallback when email relay fails and Firestore is unavailable',
        () async {
      final mockClient = MockClient((request) async {
        return http.Response('{"success": "false"}', 500);
      });

      final dataSource = ContactRemoteDataSourceImpl(
        FirebaseService(httpClient: mockClient),
        EmailRelayService(httpClient: mockClient),
      );

      expect(
        () => dataSource.submitInquiry(sampleInquiry),
        throwsA(
          isA<FirebaseFailure>().having(
            (f) => f.isNotConfigured,
            'isNotConfigured',
            isTrue,
          ),
        ),
      );
    });
  });
}
