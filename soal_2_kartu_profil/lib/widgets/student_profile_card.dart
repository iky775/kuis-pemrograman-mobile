import 'package:flutter/material.dart';
import '../models/student_model.dart';

class StudentProfileCard extends StatelessWidget {
  final Student student;

  const StudentProfileCard({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          // ignore: avoid_print
          print('Kartu ${student.name} ditekan');
        },
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 45.0,
                backgroundColor: Colors.teal,
                child: Icon(Icons.person, size: 50.0, color: Colors.white),
              ),
              const SizedBox(height: 16.0),
              Text(
                student.name,
                style: const TextStyle(
                  fontSize: 22.0,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6.0),
              Text(
                student.nim,
                style: TextStyle(fontSize: 16.0, color: Colors.grey.shade700),
              ),
              const SizedBox(height: 4.0),
              Text(
                student.programStudi,
                style: TextStyle(
                  fontSize: 16.0,
                  color: Colors.grey.shade700,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 20.0),
              TextButton(
                onPressed: () {
                  // ignore: avoid_print
                  print('Tombol Lihat Detail ditekan');
                },
                child: const Text('Lihat Detail'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
