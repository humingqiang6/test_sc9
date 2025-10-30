import 'dart:io';
import 'dart:math';

void main() async {
  // Create a Map to store grades
  Map<String, double> grades = {
    'Mathematics': 85.5,
    'Science': 92.0,
    'English': 78.5,
    'History': 88.0,
    'Art': 95.5,
  };

  // Generate a random filename
  String randomFileName = 'grades_${Random().nextInt(10000)}.txt';
  
  // Convert the map to a string format
  StringBuffer content = StringBuffer();
  content.writeln('Student Grades:');
  content.writeln('=================');
  
  grades.forEach((subject, grade) {
    content.writeln('$subject: $grade');
  });
  
  content.writeln('\nTotal subjects: ${grades.length}');
  content.writeln('Average grade: ${(grades.values.reduce((a, b) => a + b) / grades.length).toStringAsFixed(2)}');

  // Write the content to the file
  File file = File(randomFileName);
  await file.writeAsString(content.toString());
  
  print('Grades stored in file: $randomFileName');
  print('File contents:');
  print(content.toString());
}