import 'package:app2_unit_converter/calc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('converts temperature', () {
    expect(convert('Temperature', 100, '°C', '°F'), 212);
    expect(convert('Temperature', 32, '°F', '°C'), 0);
  });

  test('converts length and weight', () {
    expect(convert('Length', 1, 'm', 'cm'), closeTo(100, 0.001));
    expect(convert('Weight', 1, 'kg', 'lb'), closeTo(2.2046, 0.001));
  });

  test('calculates GPA', () {
    const courses = [Course('CSC 307', 3, 'A'), Course('GST 301', 2, 'C')];
    expect(gpa(courses), closeTo(4.2, 0.001));
    expect(gpa([]), 0);
  });
}
