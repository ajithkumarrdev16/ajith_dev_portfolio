import 'package:ajith_dev_portfolio/core/utils/input_validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('InputValidators', () {
    test('validateName rejects empty or single-character names', () {
      expect(InputValidators.validateName(''), isNotNull);
      expect(InputValidators.validateName('A'), isNotNull);
      expect(InputValidators.validateName('  A '), isNotNull);
      expect(InputValidators.validateName('Ajith Kumar'), isNull);
    });

    test('validateEmail accepts valid email and rejects malformed strings', () {
      expect(InputValidators.validateEmail(''), isNotNull);
      expect(InputValidators.validateEmail('invalid-email'), isNotNull);
      expect(InputValidators.validateEmail('user@domain'), isNotNull);
      expect(InputValidators.validateEmail('recruiter@company.com'), isNull);
    });

    test('validateSubject checks minimum length', () {
      expect(InputValidators.validateSubject(''), isNotNull);
      expect(InputValidators.validateSubject('Hi'), isNotNull);
      expect(InputValidators.validateSubject('Flutter Role'), isNull);
    });

    test('validateMessage enforces meaningful inquiry length', () {
      expect(InputValidators.validateMessage(''), isNotNull);
      expect(InputValidators.validateMessage('Short msg'), isNotNull);
      expect(
        InputValidators.validateMessage(
          'We are hiring a Flutter Developer in Chennai.',
        ),
        isNull,
      );
    });
  });
}
