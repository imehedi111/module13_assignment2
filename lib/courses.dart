import 'package:assignment_two/widgets/course_card_widget.dart';
import 'package:flutter/material.dart';

class Courses extends StatelessWidget {
  const Courses({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Module13-Assignment2',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Column(
          children: [
            Container(
              child: SizedBox(
                  height: 50,
                  child: Center(
                      child: Text(
                        'All Courses',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                          color: Colors.black,
                        ),
                  )),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 9,
              children: [
                course_single_card(
                  CourseTitle: 'App Development with Flutter',
                  CourseBatch: 12,
                  CourseImg: 'asset/flutter.jpg',
                  CourseStarting: 7,
                  EmptySeat: 3,
                ),
                course_single_card(
                  CourseTitle:
                      'Full Stack Web Development with JavaScript (MERN)',
                  CourseBatch: 13,
                  CourseImg: 'asset/mern.jpg',
                  CourseStarting: 7,
                  EmptySeat: 4,
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 9,
              children: [
                course_single_card(
                  CourseTitle: 'SQA: Manual & Automated Testing',
                  CourseBatch: 15,
                  CourseImg: 'asset/sqa.jpg',
                  CourseStarting: 7,
                  EmptySeat: 13,
                ),
                course_single_card(
                  CourseTitle:
                      'Full Stack Web Development with Python, Django & React',
                  CourseBatch: 8,
                  CourseImg: 'asset/python.jpg',
                  CourseStarting: 34,
                  EmptySeat: 95,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
