import 'package:flutter_test/flutter_test.dart';
import 'package:zedu/features/auth/data/models/organisation_plan_model.dart';

void main() {
  group('OrganisationPlanModel.fromJson plan_details', () {
    test('parses a valid plan_details map', () {
      final model = OrganisationPlanModel.fromJson(<String, dynamic>{
        'plan_details': <String, dynamic>{'id': 'plan-1', 'name': 'Pro'},
      });

      expect(model.planDetails.id, 'plan-1');
      expect(model.planDetails.name, 'Pro');
    });

    test('does not throw when plan_details is null', () {
      final model = OrganisationPlanModel.fromJson(<String, dynamic>{
        'plan_details': null,
      });

      expect(model.planDetails.id, '');
      expect(model.planDetails.name, '');
    });

    test('does not throw when plan_details is missing', () {
      expect(
        () => OrganisationPlanModel.fromJson(<String, dynamic>{}),
        returnsNormally,
      );

      final model = OrganisationPlanModel.fromJson(<String, dynamic>{});
      expect(model.planDetails.name, '');
    });

    test('falls back to a default plan when plan_details is not a map', () {
      final fromString = OrganisationPlanModel.fromJson(<String, dynamic>{
        'plan_details': 'free',
      });
      final fromList = OrganisationPlanModel.fromJson(<String, dynamic>{
        'plan_details': <dynamic>['free'],
      });

      expect(fromString.planDetails.name, '');
      expect(fromList.planDetails.name, '');
    });
  });
}
