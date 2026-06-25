import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class ProfileCard extends StatelessWidget {
  final String name;
  final String course;
  final String graduationYear;
  final String company;
  final String role;

  const ProfileCard({
    super.key,
    required this.name,
    required this.course,
    required this.graduationYear,
    required this.company,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 40,
              child: Icon(Icons.person, size: 40),
            ),
            const SizedBox(height: 10),
            Text(
              name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: AppColors.textDark,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(course),
            Text('Class of $graduationYear'),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 8),
            _infoRow(Icons.business, company),
            _infoRow(Icons.work, role),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.kwustBlue),
          const SizedBox(width: 10),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}