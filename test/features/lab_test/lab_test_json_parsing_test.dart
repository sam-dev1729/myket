import 'package:flutter_test/flutter_test.dart';
import 'package:medic_metaverse/features/lab_test/data/models/lab_test_models.dart';

void main() {
  test('parses numeric AI extraction refs and sort orders', () {
    final data = ExtractedLabTest.fromJson({
      'categories': [
        {
          'name': 'Blood Sugar',
          'sort_order': 0,
          'parameters': [
            {
              'name': 'Glucose',
              'value': '95',
              'ref_min': 70.0,
              'ref_max': 100,
              'sort_order': 0,
            },
          ],
        },
      ],
    });

    final parameter = data.categories!.single.parameters!.single;
    expect(parameter.value, '95');
    expect(parameter.refMin, '70');
    expect(parameter.refMax, '100');
    expect(parameter.sortOrder, 0);
    expect(data.categories!.single.sortOrder, 0);
  });

  test('parses numeric health markers and overview parameters', () {
    final marker = HealthKeyMarker.fromJson({
      'name': 'Glucose',
      'value': 95.0,
      'ref_min': 70,
      'ref_max': 100.0,
    });

    expect(marker.value, '95');
    expect(marker.refMin, '70');
    expect(marker.refMax, '100');

    final parameter = LabOverviewParameter.fromJson({
      'name': 'Glucose',
      'value': 95.0,
      'ref_min': 70,
      'ref_max': 100.0,
    });

    expect(parameter.value, '95');
    expect(parameter.refMin, '70');
    expect(parameter.refMax, '100');
  });
}
