import 'package:flutter/material.dart';
import '/Widgets/login_popup.dart';
import '/Widgets/navbar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget contentSection(String title, String description, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            spreadRadius: 2,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 45, color: const Color(0xFF15415F)),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF15415F),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: const TextStyle(fontSize: 18, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Navbar(onLoginPressed: () => showLoginDialog(context)),

            /// **🔥 Hero Section**
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 30),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF15415F), Color(0xFF1A5C85)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    "Ball Analytics' Coaching Assistant",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "The all-in-one platform for coaches to collaborate, analyze game film, and build playbooks effortlessly.",
                    style: TextStyle(fontSize: 20, color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 35),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF15415F),
                      padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 18),
                      textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 5,
                    ),
                    child: const Text("Download Now"),
                  ),
                ],
              ),
            ),

            /// **📌 Features Section**
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 60),
              child: Column(
                children: [
                  contentSection(
                    'Coaching Made Simple',
                    'Streamline your coaching workflow and focus on what truly matters — coaching your team on the field. Our all-in-one platform lets you collaborate with multiple coaches, build playbooks from scratch, analyze game film seamlessly, and generate practice scripts and game plans effortlessly.',
                    Icons.sports,
                  ),
                  const SizedBox(height: 25),
                  contentSection(
                    'Less Clicking, More Coaching',
                    'No more wrestling with complicated data or spending hours on endless spreadsheets. Our intuitive tools let you mark up film quickly, apply insights directly from your custom playbook, and export your annotations to platforms like Hudl, Thundercloud XOS, and more.',
                    Icons.analytics,
                  ),
                  const SizedBox(height: 25),
                  contentSection(
                    'A Return to What Matters',
                    'Tired of software that’s heavy on analytics and light on practical application? We’re cutting out the fluff to bring you what you actually need: a streamlined coaching assistant that aligns with the way you work.',
                    Icons.tune,
                  ),
                  const SizedBox(height: 25),
                  contentSection(
                    'See It in Action',
                    'Watch our quick tutorial to discover how seamlessly we integrate with your current film tools, efficiently help you build your playbook, and smoothly design scripts and call sheets—so you spend less time behind a screen and more time coaching on the field.',
                    Icons.video_collection,
                  ),
                ],
              ),
            ),

            /// **🎥 Video Demo Section**
            const SizedBox(height: 40),
            Center(
              child: Container(
                width: 600,
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.black,
                  border: Border.all(color: Colors.white, width: 3),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black45,
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const Icon(
                      Icons.play_circle_fill,
                      color: Colors.white,
                      size: 80,
                    ),
                    Positioned(
                      bottom: 15,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          "Watch Demo",
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// **🚀 CTA Section**
            const SizedBox(height: 50),
            Center(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF15415F),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 22),
                  textStyle: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 8,
                ),
                child: const Text("Get Started Now"),
              ),
            ),

            /// **⚡ Footer**
            const SizedBox(height: 40),
            Container(
              color: const Color(0xFF103249),
              padding: const EdgeInsets.all(20),
              child: const Center(
                child: Text(
                  "© 2025 Ball Analytics. All rights reserved.",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
