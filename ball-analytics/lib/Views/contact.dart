import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '/Widgets/login_popup.dart';
import '/Widgets/navbar.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  /// Helper function to create section headers
  Widget sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Color(0xFF15415F),
        ),
      ),
    );
  }

  /// Helper function for social media links
  Widget socialMediaIcon(IconData icon, String platform) {
    return Row(
      children: [
        Icon(icon, size: 24, color: const Color(0xFF15415F)),
        const SizedBox(width: 10),
        Text(platform, style: const TextStyle(fontSize: 18)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Navbar(onLoginPressed: () => showLoginDialog(context)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  const Text(
                    "Contact Us",
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF15415F),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Have questions? Need support? Want to join our team? We're here to help!",
                    style: TextStyle(fontSize: 18, color: Colors.black87),
                  ),
                  const SizedBox(height: 30),

                  // Email Section
                  sectionHeader("Email"),
                  ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF15415F),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: const Icon(Icons.email),
                    label: const Text("management@ball-analytics.com"),
                  ),

                  // Phone Section
                  sectionHeader("Phone"),
                  ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF15415F),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: const BorderSide(color: Color(0xFF15415F)),
                      ),
                    ),
                    icon: const Icon(Icons.phone),
                    label: const Text("(317)-674-2352"),
                  ),

                  // Address Section
                  sectionHeader("Address"),
                  const Text(
                    "(Changing Locations, Will Update Soon)",
                    style: TextStyle(fontSize: 18),
                  ),

                  // Social Media Section
                  sectionHeader("Social Media"),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      socialMediaIcon(FontAwesomeIcons.twitter, "X (Twitter)"),
                      socialMediaIcon(FontAwesomeIcons.instagram, "Instagram"),
                      socialMediaIcon(FontAwesomeIcons.facebook, "Facebook"),
                      socialMediaIcon(FontAwesomeIcons.threads, "Threads"),
                      socialMediaIcon(FontAwesomeIcons.linkedin, "LinkedIn"),
                    ],
                  ),

                  // Join the Team Section
                  sectionHeader("Join the Team"),
                  const Text(
                    "Interested in working with us? Send us an email!",
                    style: TextStyle(fontSize: 18),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF15415F),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: const Icon(Icons.people),
                    label: const Text("management@ball-analytics.com"),
                  ),

                  // Feature Suggestions Section
                  sectionHeader("Feature Suggestions? Need Something Custom?"),
                  const Text(
                    "Let us know how we can improve!",
                    style: TextStyle(fontSize: 18),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF15415F),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: const BorderSide(color: Color(0xFF15415F)),
                      ),
                    ),
                    icon: const Icon(Icons.lightbulb),
                    label: const Text("management@ball-analytics.com"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
