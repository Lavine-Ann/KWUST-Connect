import 'package:flutter/material.dart';

void main() {
  runApp(const KwustAlumniApp());
}

class KwustAlumniApp extends StatelessWidget {
  const KwustAlumniApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KWUST Alumni Network',
      theme: ThemeData(
        fontFamily: 'Arial',
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const kwustBlue = Color(0xFF1E2F97);
  static const kwustRed = Color(0xFFE1251B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Container(
          color: kwustBlue,
          child: ListView(
            children: [
              const SizedBox(height: 30),

              Center(
                child: Image.network(
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHWREKRJv5-FpKqfa9708Ud8ff9tAdsHHLFg&s',
                  height: 90,
                ),
              ),

              const SizedBox(height: 15),

              const Center(
                child: Text(
                  'KWUST',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const Center(
                child: Text(
                  'ALUMNI NETWORK',
                  style: TextStyle(
                    color: kwustRed,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              menuTile(Icons.home, "Home", true),
              menuTile(Icons.person, "My Profile", false),
              menuTile(Icons.people, "Alumni Directory", false),
              menuTile(Icons.message, "Messaging", false),
              menuTile(Icons.work, "Jobs", false),
              menuTile(Icons.event, "Events", false),
              menuTile(Icons.school, "Mentorship", false),
              menuTile(Icons.group, "Groups", false),
              menuTile(Icons.settings, "Settings", false),
            ],
          ),
        ),
      ),

      appBar: AppBar(
        backgroundColor: kwustBlue,
        title: const Text(
          "KWUST Alumni Network",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // WELCOME BANNER
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [
                    kwustBlue,
                    Color(0xFF3246C7),
                  ],
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: const [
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
                          "Connecting KWUST Graduates Worldwide",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 18,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Connect • Network • Mentor • Grow",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Image.network(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHWREKRJv5-FpKqfa9708Ud8ff9tAdsHHLFg&s',
                    height: 150,
                  ),
                ],
              ),
            ),

            // PROFILE CARD
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 6,
                    color: Colors.black12,
                  )
                ],
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    child: Icon(Icons.person, size: 40),
                  ),

                  const SizedBox(width: 20),

                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Jane Wanjiku",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text("BSc Information Technology"),
                      Text("Class of 2024"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // QUICK ACTIONS
            Wrap(
              spacing: 20,
              runSpacing: 20,
              children: [
                actionCard(Icons.people, "Alumni Directory"),
                actionCard(Icons.work, "Jobs"),
                actionCard(Icons.event, "Events"),
                actionCard(Icons.school, "Mentorship"),
              ],
            ),

            const SizedBox(height: 30),

            // EVENTS
            sectionTitle("Upcoming Events"),

            eventCard(
              "KWUST Alumni Reunion",
              "15 July 2026",
            ),

            eventCard(
              "Career Talk: Women in Technology",
              "25 July 2026",
            ),

            eventCard(
              "Industry Networking Forum",
              "30 July 2026",
            ),

            eventCard(
              "Research & Innovation Summit",
              "10 August 2026",
            ),

            const SizedBox(height: 30),

            // JOBS
            sectionTitle("Job Opportunities"),

            jobCard("Software Developer"),
            jobCard("Data Analyst"),
            jobCard("Cybersecurity Associate"),
            jobCard("Systems Administrator"),

            const SizedBox(height: 30),

            // PEOPLE YOU MAY KNOW
            sectionTitle("People You May Know"),

            alumniCard(
              "Mercy Njeri",
              "BSc IT",
              "Class of 2022",
              "Safaricom",
            ),

            alumniCard(
              "Faith Wangari",
              "BSc Computer Science",
              "Class of 2023",
              "KCB Bank",
            ),

            alumniCard(
              "Ann Wambui",
              "BSc IT",
              "Class of 2021",
              "Microsoft",
            ),

            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  static Widget menuTile(
      IconData icon,
      String title,
      bool active) {
    return ListTile(
      tileColor: active ? kwustRed : null,
      leading: Icon(icon, color: Colors.white),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
        ),
      ),
    );
  }

  static Widget actionCard(
      IconData icon,
      String title) {
    return Card(
      elevation: 4,
      child: SizedBox(
        width: 220,
        height: 150,
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 50,
              color: kwustBlue,
            ),
            const SizedBox(height: 10),
            Text(title),
          ],
        ),
      ),
    );
  }

  static Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  static Widget eventCard(
      String title,
      String date) {
    return ListTile(
      leading: const Icon(
        Icons.event,
        color: kwustBlue,
      ),
      title: Text(title),
      subtitle: Text(date),
    );
  }

  static Widget jobCard(String title) {
    return ListTile(
      leading: const Icon(
        Icons.work,
        color: kwustBlue,
      ),
      title: Text(title),
    );
  }

  static Widget alumniCard(
    String name,
    String course,
    String year,
    String company,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 8,
      ),
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.person),
        ),
        title: Text(name),
        subtitle: Text(
          "$course\n$year\n$company",
        ),
      ),
    );
  }
}