import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../widgets/alumni_feed.dart';
import '../widgets/events_panel.dart';
import '../widgets/jobs_panel.dart';
import '../widgets/profile_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const Color kwustBlue = AppColors.kwustBlue;
  static const Color kwustRed = AppColors.kwustRed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Row(
        children: [
          Container(
            width: 260,
            color: kwustBlue,
            child: Column(
              children: [
                const SizedBox(height: 20),
                Image.network(
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHWREKRJv5-FpKqfa9708Ud8ff9tAdsHHLFg&s',
                  height: 90,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.error,
                    color: Colors.white,
                    size: 60,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'KWUST\nALUMNI NETWORK',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
                const SizedBox(height: 30),
                menu(Icons.home, "Home", true),
                menu(Icons.person, "My Profile", false),
                menu(Icons.people, "Alumni Directory", false),
                menu(Icons.chat, "Messaging", false),
                menu(Icons.article, "Posts", false),
                menu(Icons.work, "Jobs", false),
                menu(Icons.event, "Events", false),
                menu(Icons.school, "Mentorship", false),
                menu(Icons.group, "Groups", false),
                menu(Icons.settings, "Settings", false),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kwustRed,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    onPressed: () {},
                    child: const Text(
                      "Invite Alumni",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      hintText: "Search alumni, jobs, posts...",
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: kwustBlue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Welcome to the\nKWUST Alumni Network",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 34,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 15),
                              Text(
                                "Connect • Network • Mentor • Grow",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 18,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Image.network(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHWREKRJv5-FpKqfa9708Ud8ff9tAdsHHLFg&s',
                          height: 180,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(
                            Icons.error,
                            color: Colors.white70,
                            size: 100,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const TextField(
                            decoration: InputDecoration(
                              hintText: "Share an update with fellow alumni...",
                            ),
                          ),
                          const SizedBox(height: 15),
                          Align(
                            alignment: Alignment.centerRight,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: kwustBlue,
                              ),
                              onPressed: () {},
                              child: const Text(
                                "Post",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const AlumniFeed(),
                ],
              ),
            ),
          ),
          Container(
            width: 320,
            color: Colors.white,
            child: const Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  ProfileCard(
                    name: 'Jane Wanjiku',
                    course: 'BSc Information Technology',
                    graduationYear: '2024',
                    company: 'Safaricom',
                    role: 'Software Engineer',
                  ),
                  SizedBox(height: 20),
                  EventsPanel(),
                  SizedBox(height: 20),
                  JobsPanel(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget menu(IconData icon, String title, bool active) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: active ? kwustRed : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}