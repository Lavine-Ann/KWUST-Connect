import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AlumniFeed extends StatelessWidget {
  const AlumniFeed({super.key});

  @override
  Widget build(BuildContext context) {
    final posts = [
      {
        'name': 'Mercy Njeri',
        'time': '2 hours ago',
        'text': 'Excited to share that I have joined Safaricom as a Software Engineer!',
      },
      {
        'name': 'Jane Wanjiku',
        'time': '1 day ago',
        'text': 'We are looking for interns in our Nairobi office. KWUST alumni are welcome to apply.',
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
              'Alumni Feed',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 14),
            ...posts.map(
              (post) => Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 18,
                          child: Icon(Icons.person, size: 18),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            post['name']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Text(
                          post['time']!,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(post['text']!),
                    const SizedBox(height: 10),
                    const Row(
                      children: [
                        Icon(Icons.favorite_border, size: 18),
                        SizedBox(width: 12),
                        Icon(Icons.chat_bubble_outline, size: 18),
                        SizedBox(width: 12),
                        Icon(Icons.share_outlined, size: 18),
                      ],
                    ),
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