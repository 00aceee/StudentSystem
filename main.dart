/*
==== Student Management System ====
  1. Add Student
  2. View Students
  3. Update Student
  4. Search Student
  5. Exit
===================================
  Enter your choice:
===================================
*/

import 'dart:io';

List<Map<String, dynamic>> students = [];

void main() {
  while (true) {
    try {
      print('\n==== Student Management System ====');
      print('  1. Add Student');
      print('  2. View Students');
      print('  3. Update Student');
      print('  4. Search Student');
      print('  5. Exit');
      print('===================================');
      stdout.write('  Enter your choice: ');
      int? choice = int.parse(stdin.readLineSync()!);

      switch (choice) {
        case 1:
          print('\nYou selected: Add Student');
          addStudent();
          break;
        case 2:
          print('\nYou selected: View Students');
          viewStudents();
          break;
        case 3:
          print('\nYou selected: Update Student');
          updateStudent();
          break;
        case 4:
          print('\nYou selected: Search Student');
          searchStudent();
          break;
        case 5:
          print('\nExiting the system. Goodbye!');
          exit(0);
        default:
          print('\nInvalid choice! Please try again.');
      }
    } catch (e) {
      print('An error occurred: $e');
    }
  }
}

void addStudent() {
  stdout.write('Enter student ID: ');
  String? id = stdin.readLineSync();
  stdout.write('Enter student name: ');
  String? name = stdin.readLineSync();
  stdout.write('Enter student age: ');
  int? age = int.parse(stdin.readLineSync()!);
  stdout.write('Enter student course: ');
  String? course = stdin.readLineSync();

  students.add({'id': id, 'name': name, 'age': age, 'course': course});

  print('Student added successfully!');
}

void viewStudents() {
  if (students.isEmpty) {
    print('No students found.');
  } else {
    print('List of Students:');
    for (var student in students) {
      print(
        '{ID: ${student['id']}, Name: ${student['name']}, Age: ${student['age']}, Course: ${student['course']}}',
      );
    }
    print('');
  }
}

void updateStudent() {
  stdout.write('Enter the ID of the student to update: ');
  String? id = stdin.readLineSync();

  int index = students.indexWhere((s) => s['id'] == id);
  if (index == -1) {
    print('Student not found.');
    return;
  }

  print('Enter new details (press Enter to keep current):');
  stdout.write('Enter student name (${students[index]['name']}): ');
  String? name = stdin.readLineSync();
  if (name != null && name.isNotEmpty) {
    students[index]['name'] = name;
  }

  stdout.write('Enter student age (${students[index]['age']}): ');
  String? ageStr = stdin.readLineSync();
  if (ageStr != null && ageStr.isNotEmpty) {
    students[index]['age'] = int.tryParse(ageStr) ?? students[index]['age'];
  }

  stdout.write('Enter student course (${students[index]['course']}): ');
  String? course = stdin.readLineSync();
  if (course != null && course.isNotEmpty) {
    students[index]['course'] = course;
  }

  print('Student updated successfully!');
}

void searchStudent() {
  stdout.write('Enter student ID or Name to search: ');
  String? query = stdin.readLineSync();

  if (query == null || query.isEmpty) {
    print('Invalid input.');
    return;
  }

  var results = students.where(
    (s) =>
        s['id'].toString().contains(query) ||
        s['name'].toString().toLowerCase().contains(query.toLowerCase()),
  );

  if (results.isEmpty) {
    print('No students found.');
  } else {
    print('Search Results:');
    for (var student in results) {
      print(
        '{ID: ${student['id']}, Name: ${student['name']}, Age: ${student['age']}, Course: ${student['course']}}',
      );
    }
    print('');
  }
}
