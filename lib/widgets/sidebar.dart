import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  final String selectedItem;
  final ValueChanged<String> onItemSelected;

  const Sidebar({
    super.key,
    required this.selectedItem,
    required this.onItemSelected,
  });

  Widget _buildItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    final isSelected = selectedItem == value;

    return InkWell(
      onTap: () => onItemSelected(value),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white.withValues(alpha: 0.14) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: 22,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      color: Theme.of(context).primaryColor,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            CircleAvatar(
              radius: 34,
              backgroundColor: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Image.asset(
                  'assets/images/kwust_logo.png',
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'KWUST',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'ALUMNI NETWORK',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildItem(context, icon: Icons.home, label: 'Home', value: 'home'),
                    _buildItem(context, icon: Icons.person, label: 'My Profile', value: 'profile'),
                    _buildItem(context, icon: Icons.groups, label: 'Alumni Directory', value: 'directory'),
                    _buildItem(context, icon: Icons.message, label: 'Messaging', value: 'messaging'),
                    _buildItem(context, icon: Icons.work, label: 'Jobs', value: 'jobs'),
                    _buildItem(context, icon: Icons.event, label: 'Events', value: 'events'),
                    _buildItem(context, icon: Icons.school, label: 'Mentorship', value: 'mentorship'),
                    _buildItem(context, icon: Icons.groups_2, label: 'Groups', value: 'groups'),
                    _buildItem(context, icon: Icons.settings, label: 'Settings', value: 'settings'),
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