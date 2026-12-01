import 'package:flutter_test/flutter_test.dart';
import 'package:zedu/features/auth/data/models/plan_details_model.dart';

PlanDetailsModel _parse(Object? createdAt, Object? updatedAt) {
  return PlanDetailsModel.fromJson(<String, dynamic>{
    'id': 'plan-1',
    'name': 'Pro',
    'created_at': createdAt,
    'updated_at': updatedAt,
  });
}

void main() {
  final fallback = DateTime.utc(1);

  group('PlanDetailsModel.fromJson dates', () {
    test('parses valid ISO-8601 timestamps', () {
      final model = _parse('2026-11-07T17:02:57.741Z', '2026-11-26T08:27:02Z');

      expect(model.createdAt, DateTime.utc(2026, 11, 7, 17, 2, 57, 741));
      expect(model.updatedAt, DateTime.utc(2026, 11, 26, 8, 27, 2));
      expect(model.createdAt.isUtc, isTrue);
    });

    test('falls back to 0001-01-01 UTC when dates are null', () {
      final model = _parse(null, null);

      expect(model.createdAt, fallback);
      expect(model.updatedAt, fallback);
    });

    test('falls back when the date keys are missing', () {
      final model = PlanDetailsModel.fromJson(<String, dynamic>{'id': 'p2'});

      expect(model.createdAt, fallback);
      expect(model.updatedAt, fallback);
    });

    test('falls back on empty strings instead of throwing', () {
      expect(() => _parse('', ''), returnsNormally);

      final model = _parse('', '');
      expect(model.createdAt, fallback);
      expect(model.updatedAt, fallback);
    });

    test('falls back on malformed dates instead of throwing', () {
      final model = _parse('yesterday', '31/12/2026');

      expect(model.createdAt, fallback);
      expect(model.updatedAt, fallback);
    });

    test('falls back on non-string values', () {
      final model = _parse(12345, true);

      expect(model.createdAt, fallback);
      expect(model.updatedAt, fallback);
    });
  });
}
