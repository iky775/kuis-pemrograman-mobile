import 'package:flutter/material.dart';
import '../models/student_model.dart';
import '../widgets/student_profile_card.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final Student mockStudent = Student(
      name: 'Ricky Firman Syah',
      nim: '231080200072',
      programStudi: 'Informatika',
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Profil Mahasiswa')),
      backgroundColor: Colors.teal.shade50,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: StudentProfileCard(student: mockStudent),
        ),
      ),
    );
  }
}
