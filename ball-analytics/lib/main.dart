import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Import your routes file.
import 'routes.dart';

// A global key that allows navigation without needing a BuildContext.
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  // Ensures that Flutter is initialized before any plugin usage
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase with your unique URL and ANON key
  await Supabase.initialize(
    url: 'https://vshsjbpwxegydlfpljjz.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZzaHNqYnB3eGVneWRsZnBsamp6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzgyMDUyMDEsImV4cCI6MjA1Mzc4MTIwMX0.iiw_TFEYaF3EGj35wq3JpsQsKg0r_blCTMVKNQx-Pak',
  );

  // Run the Flutter app
  runApp(BallAnalyticsApp());
}

class BallAnalyticsApp extends StatefulWidget {
  @override
  _BallAnalyticsAppState createState() => _BallAnalyticsAppState();
}

class _BallAnalyticsAppState extends State<BallAnalyticsApp> {
  @override
  void initState() {
    super.initState();
    checkForSession();
  }

  Future<void> checkForSession() async {
    final supabase = Supabase.instance.client;
    final session = supabase.auth.currentSession;

    if (session != null && session.user != null) {
      navigatorKey.currentState?.pushReplacementNamed(AppRoutes.myteam);
    } else {
      supabase.auth.onAuthStateChange.listen((data) {
        final session = data.session;
        if (session != null && session.user != null) {
          navigatorKey.currentState?.pushReplacementNamed(AppRoutes.myteam);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ball Analytics',
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      initialRoute: AppRoutes.home,
      routes: AppRoutes.getRoutes(),
    );
  }
}
