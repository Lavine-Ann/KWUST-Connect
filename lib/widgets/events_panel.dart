import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class EventsPanel extends StatelessWidget {
  const EventsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final events = [
      {
        'title': 'KWUST Alumni Reunion',
        'date': '12 July 2026',
      },
      {
        'title': 'Career Guidance Webinar',
        'date': '26 July 2026',
      },
      {
        'title': 'Networking Night',
        'date': '10 August 2026',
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
              'Upcoming Events',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 14),
            ...events.map(
              (event) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.event, color: AppColors.kwustBlue),
                title: Text(event['title']!),
                subtitle: Text(event['date']!),
              ),
            ),
          ],
        ),
      ),
    );
  }
}