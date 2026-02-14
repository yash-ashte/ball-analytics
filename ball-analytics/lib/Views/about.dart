import 'package:flutter/material.dart';
import '/Widgets/login_popup.dart';
import '/Widgets/navbar.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  /// Reusable section widget
  Widget section(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF15415F),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: const TextStyle(fontSize: 18, height: 1.6, color: Colors.black87),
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

            /// Hero section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 30),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF15415F), Color(0xFF1E567C)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    "About Ball Analytics",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "The next generation of football coaching tools, built by coaches for coaches.",
                    style: TextStyle(fontSize: 20, color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            /// Main content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 50),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  section(
                    "Our Story",
                    "Ball Analytics was born from a desire to bring coaching back to the field—where it belongs. It started in a film room at Purdue University's Kozuch Football Performance Complex, where hours were wasted tediously entering data into spreadsheets. Week after week, graduate assistants and offensive coordinators spent their weekends hunched over keyboards, breaking down film play by play and copying endless formations into practice scripts. The process was slow, clunky, and took valuable time away from what mattered most: building a winning strategy and connecting with players on the field. Watching this frustration unfold, our founder knew there had to be a better way—one that merged efficiency with the realities of a coach’s workflow.",
                  ),

                  /// Founder Section with Image
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            'assets/founder.jpg', // Placeholder for founder's image
                            width: 150,
                            height: 150,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: section(
                            "Our Founder",
                            "Ball Analytics is owned and managed by Christian Gelov, a former Purdue University quarterback and a recent graduate in Aeronautical and Astronautical Engineering. His unique blend of technical expertise and high-level playing experience gives him a rare perspective. As a student-athlete, Christian witnessed firsthand the inefficiencies that weighed down even top-tier programs. Leveraging his background in engineering and his deep understanding of the game, he set out to design software that solves the real challenges coaches face every day.",
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),
                  section(
                    "Our Mission",
                    "Our mission is simple: Coaching Made Simple. We offer a platform designed by football coaches and players, for football coaches and players. We’re not here to drown you in unnecessary data or flashy analytics. Instead, we focus on practical solutions: efficient film annotation, seamless playbook building, quick practice script creation, and hassle-free game-planning. We want to free up your time so you can do what you do best—coach your team to victory.",
                  ),

                  section(
                    "Why Ball Analytics?",
                    "At the heart of it all, Ball Analytics is about returning to the essence of football coaching. We blend engineering precision with a coach’s intuitive feel for the game. Our software isn’t just another product—it’s a direct response to the challenges coaches face, engineered by someone who has stood in their shoes. We’re here to help you reclaim your time, streamline your process, and step onto the field with the confidence that every behind-the-scenes detail has been handled. With Ball Analytics, you get to focus on what truly matters—developing great athletes, refining winning strategies, and enjoying the game you love.",
                  ),
                ],
              ),
            ),

            /// Call to Action
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 50),
              color: const Color(0xFF15415F),
              child: Column(
                children: [
                  const Text(
                    "Ready to Transform Your Coaching?",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF15415F),
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                      textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text("Get Started"),
                  ),
                ],
              ),
            ),

            /// Footer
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
