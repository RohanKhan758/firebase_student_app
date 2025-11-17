import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<StudentData> _DataList = [];

  bool _inProgress = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getStudentData();
  }

  Future<void> _getStudentData() async {
    _inProgress = true;
    setState(() {});
    _DataList.clear();
    final snapshots = await FirebaseFirestore.instance
        .collection('students')
        .get();

    for (QueryDocumentSnapshot<Map<String, dynamic>> doc in snapshots.docs) {
      _DataList.add(
        StudentData(
          id: doc.id,
          course: doc.get('course'),
          name: doc.get('name'),
          rollNumber: doc.get('rollNumber'),
        ),
      );
    }
    _inProgress = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Student App',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Visibility(
        visible: _inProgress == false,
        replacement: Center(
          child: CircularProgressIndicator(),
        ),
        child: ListView.builder(
          itemCount: _DataList.length,
          itemBuilder: (context, index) {
            final studentData = _DataList[index];
            return ListTile(
              title: Text(studentData.name),
              subtitle: Text("Course: ${studentData.course}"),
              trailing: Text('RollNumber: ${studentData.rollNumber}'),
              leading: Icon(Icons.person),
            );
          },
        ),
      ),
    );
  }
}

class StudentData {
  final String id;
  final String course;
  final String name;
  final int rollNumber;

  StudentData({
    required this.id,
    required this.course,
    required this.name,
    required this.rollNumber,
  });
}
