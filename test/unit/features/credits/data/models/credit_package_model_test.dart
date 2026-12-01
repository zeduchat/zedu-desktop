import 'package:flutter_test/flutter_test.dart';
import 'package:zedu/features/credits/data/models/credit_package_model.dart';

Map<String, dynamic> _payload({Object? price, Object? credits}) {
  return <String, dynamic>{
    'id': 'pkg-1',
    'name': 'Starter',
    'description': 'Starter pack',
    'price': price,
    'credits': credits,
    'benefits': <dynamic>['Priority support'],
  };
}

void main() {
  group('CreditPackageModel.fromJson price and credits', () {
    test('parses numeric values', () {
      final model = CreditPackageModel.fromJson(
        _payload(price: 1900, credits: 500),
      );

      expect(model.price, 1900);
      expect(model.credits, 500);
    });

    test('parses string-encoded numbers instead of throwing', () {
      final model = CreditPackageModel.fromJson(
        _payload(price: '1900', credits: '500'),
      );

      expect(model.price, 1900);
      expect(model.credits, 500);
    });

    test('parses decimal numbers and decimal strings', () {
      final model = CreditPackageModel.fromJson(
        _payload(price: 1900.0, credits: '500.0'),
      );

      expect(model.price, 1900);
      expect(model.credits, 500);
    });

    test('trims whitespace around string numbers', () {
      final model = CreditPackageModel.fromJson(
        _payload(price: ' 1900 ', credits: ' 500 '),
      );

      expect(model.price, 1900);
      expect(model.credits, 500);
    });

    test('falls back to 0 for null, empty and non-numeric values', () {
      final nullModel = CreditPackageModel.fromJson(_payload());
      final emptyModel = CreditPackageModel.fromJson(
        _payload(price: '', credits: ''),
      );
      final textModel = CreditPackageModel.fromJson(
        _payload(price: 'abc', credits: 'free'),
      );

      expect(nullModel.price, 0);
      expect(nullModel.credits, 0);
      expect(emptyModel.price, 0);
      expect(emptyModel.credits, 0);
      expect(textModel.price, 0);
      expect(textModel.credits, 0);
    });

    test('falls back to 0 when the keys are missing', () {
      final model = CreditPackageModel.fromJson(<String, dynamic>{
        'id': 'pkg-2',
        'name': 'Empty',
      });

      expect(model.price, 0);
      expect(model.credits, 0);
    });
  });
}
