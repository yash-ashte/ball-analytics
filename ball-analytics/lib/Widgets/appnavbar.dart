import 'package:flutter/material.dart';

class AppNavbar extends StatelessWidget {
  const AppNavbar({super.key});

  // Helper method to generate navigation buttons with hover effects
  Widget buildNavButton(BuildContext context, String route, String title) {
    final String? currentRoute = ModalRoute.of(context)?.settings.name;
    final bool isActive = currentRoute == route;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: TextButton(
        onPressed: () {
          Navigator.pushReplacementNamed(context, route);
        },
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: isActive ? Colors.white : Colors.grey.shade300,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
      decoration: BoxDecoration(
        color: const Color(0xFF0D3B66),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            spreadRadius: 5,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo container
          Row(
            children: [
              Image.asset(
                'logo.jpg',
                height: 60,
                fit: BoxFit.contain,
              ),
            ],
          ),
          // Navigation tabs
          Row(
            children: [
              buildNavButton(context, '/myteam', 'My Team'),
              buildNavButton(context, '/playbook', 'Playbook'),
              buildNavButton(context, '/film', 'Film'),
              buildNavButton(context, '/analytics', 'Analytics'),
              buildNavButton(context, '/gameplan', 'Game Plan'),
              buildNavButton(context, '/account', 'Account'),
            ],
          ),
        ],
      ),
    );
  }
}