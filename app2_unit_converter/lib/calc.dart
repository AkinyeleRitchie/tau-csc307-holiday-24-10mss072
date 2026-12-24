// Pure calculation functions, kept apart from the UI so they can be tested.

const lengthInMetres = {'m': 1.0, 'ft': 0.3048, 'cm': 0.01};
const weightInKg = {'kg': 1.0, 'lb': 0.45359237, 'g': 0.001};
const gradePoints = {'A': 5, 'B': 4, 'C': 3, 'D': 2, 'E': 1, 'F': 0};

double convert(String category, double value, String from, String to) {
  if (category == 'Temperature') {
    final celsius = from == '°F' ? (value - 32) * 5 / 9 : value;
    return to == '°F' ? celsius * 9 / 5 + 32 : celsius;
  }
  final factors = category == 'Length' ? lengthInMetres : weightInKg;
  return value * factors[from]! / factors[to]!;
}

class Course {
  const Course(this.name, this.units, this.grade);
  final String name;
  final int units;
  final String grade;
}

double gpa(List<Course> courses) {
  var units = 0;
  var points = 0;
  for (final course in courses) {
    units += course.units;
    points += course.units * gradePoints[course.grade]!;
  }
  return units == 0 ? 0 : points / units;
}
