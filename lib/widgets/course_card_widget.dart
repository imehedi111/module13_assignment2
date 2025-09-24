import 'package:flutter/material.dart';

class course_single_card extends StatelessWidget {
  final String CourseTitle;
  final String CourseImg;
  final int CourseBatch;
  final int EmptySeat;
  final int CourseStarting;

  const course_single_card({
    super.key,
    required this.CourseTitle,
    required this.CourseImg,
    required this.CourseBatch,
    required this.EmptySeat,
    required this.CourseStarting,
  });

  //card design update here
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 190,
      height: 330,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(width: 1, color: Colors.grey),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 130,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(CourseImg),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 5,
                right: 5,
                top: 10,
                bottom: 8,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 3,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: Colors.grey.shade300,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 6,
                        right: 6,
                        top: 5,
                        bottom: 5,
                      ),
                      child: Text(
                        'ব্যাচ $CourseBatch',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 8,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: Colors.grey.shade300,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 6,
                        right: 6,
                        top: 5,
                        bottom: 5,
                      ),
                      child: Row(
                        children: [
                          Icon(size: 10, Icons.groups),
                          SizedBox(width: 3),
                          Text(
                            '$EmptySeat সিট বাকি',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 8,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: Colors.grey.shade300,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 6,
                        right: 6,
                        top: 5,
                        bottom: 5,
                      ),
                      child: Row(
                        children: [
                          Icon(size: 10, Icons.schedule),
                          SizedBox(width: 3),
                          Text(
                            '$CourseStarting দিন বাকি',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 8,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(child: Divider(height: 5)),
            Container(
              height: 90,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text( CourseTitle,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            Container(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 10,
                  right: 10,
                  bottom: 5,
                  top: 5,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      elevation: 4,
                      fixedSize: Size.infinite,
                      backgroundColor: Colors.grey.shade200,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    iconAlignment: IconAlignment.end,
                    onPressed: () {},
                    label: Text(
                      'বিস্তারিত দেখি',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    icon: Icon(Icons.arrow_forward),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
