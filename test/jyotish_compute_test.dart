import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:jyotish/astronomy.dart';

void main() {
  group('JyotishCompute persistent worker isolate', () {
    tearDownAll(() async {
      await JyotishCompute.dispose();
    });

    test('reuses the same background worker isolate across calls', () async {
      final firstId = await JyotishCompute.run(
        () => identityHashCode(Isolate.current),
      );
      final secondId = await JyotishCompute.run(
        () => identityHashCode(Isolate.current),
      );

      expect(firstId, equals(secondId));
      expect(firstId, isNot(equals(identityHashCode(Isolate.current))));
    });

    test(
      'propagates errors from worker isolate without poisoning queue',
      () async {
        await expectLater(
          JyotishCompute.run<int>(() => throw StateError('boom')),
          throwsStateError,
        );

        final recovered = await JyotishCompute.run(() => 42);
        expect(recovered, equals(42));
      },
    );
  });
}
