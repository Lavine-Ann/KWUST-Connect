import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class JobsPanel extends StatelessWidget {
  const JobsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final jobs = [
      {
        'title': 'Graduate Trainee - IT',
        'company': 'TechCorp Kenya',
        'location': 'Nairobi',
      },
      {
        'title': 'Junior Software Developer',
        'company': 'SoftWave Ltd',
        'location': 'Remote',
      },
      {
        'title': 'Business Analyst Intern',
        'company': 'FinSolve Africa',
        'location': 'Nairobi',
      },
    ];

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Job Opportunities',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 14),
            ...jobs.map(
              (job) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      job['title']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text('${job['company']} • ${job['location']}'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}