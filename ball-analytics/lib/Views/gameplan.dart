import 'package:flutter/material.dart';
// The login dialog if you want to show it from anywhere
// The custom navbar
import '/Widgets/appnavbar.dart';
class GameplanPage extends StatelessWidget {
  const GameplanPage({super.key});


@override
  Widget build(BuildContext context) {
    return Scaffold(
      // We won't use the default AppBar, since we're including the AppNavbar at the top
      body: SingleChildScrollView(
        child: Column(
          children: [
            // The custom app navbar at the top
            const AppNavbar(),

            // Main content for the "My Team" page
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Center(
                child: Text(
                  'Create a Practice Script or Game Call Sheet Page',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}