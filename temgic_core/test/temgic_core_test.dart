import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_core/temgic_core.dart';

void main() {
  group('TmResult', () {
    test('when success returns data', () {
      const TmResult<int> result = TmSuccess(42);

      final value = result.when(success: (data) => data, error: (_) => -1);

      expect(value, 42);
      expect(result.isSuccess, isTrue);
      expect(result.isError, isFalse);
      expect(result.dataOrNull, 42);
      expect(result.failureOrNull, isNull);
    });

    test('when error returns failure', () {
      const TmResult<int> result = TmError(TmServerFailure(technicalMessage: 'boom'));

      final failure = result.when(success: (_) => null, error: (f) => f);

      expect(failure, isA<TmServerFailure>());
      expect(result.isError, isTrue);
      expect(result.failureOrNull, isA<TmServerFailure>());
    });
  });

  group('tmHandleRepositoryCall', () {
    test('returns success on value', () async {
      final result = await tmHandleRepositoryCall<int>(action: () async => 7, operation: 'test');

      expect(result, isA<TmSuccess<int>>());
      expect(result.dataOrNull, 7);
    });

    test('keeps raw error text only in technicalMessage', () async {
      final result = await tmHandleRepositoryCall<int>(
        action: () async => throw TmServerException(message: 'HTTP 500 stack trace'),
        operation: 'test',
      );

      final failure = result.failureOrNull!;

      expect(failure, isA<TmServerFailure>());
      expect(failure.technicalMessage, contains('HTTP 500 stack trace'));
      expect(failure.userMessage, isNotEmpty);
      expect(failure.userMessage, isNot(contains('HTTP 500')));
    });

    test('maps unknown errors to unknown failure', () async {
      final result = await tmHandleRepositoryCall<int>(
        action: () async => throw Exception('unexpected'),
        operation: 'op',
      );

      expect(result.failureOrNull, isA<TmUnknownFailure>());
    });
  });

  group('TmMessages', () {
    tearDown(TmMessages.reset);

    test('default messages are non-empty for every failure type', () {
      for (final type in TmFailureType.values) {
        expect(TmMessages.failures(type), isNotEmpty);
      }
    });

    test('default messages are non-empty for every biometric error', () {
      for (final error in TmBiometricError.values) {
        expect(TmMessages.biometric(error), isNotEmpty);
      }
    });

    test('allows overriding resolvers', () {
      TmMessages.failures = (_) => 'custom message';

      const failure = TmServerFailure();

      expect(failure.userMessage, 'custom message');
    });
  });
}
