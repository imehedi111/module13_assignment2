import 'package:assignment_two/courses.dart';
import 'package:flutter/material.dart';

class Assignment2 extends StatelessWidget {
  const Assignment2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Module12-Assignment2',
      home: Courses(),
    );
  }
}
