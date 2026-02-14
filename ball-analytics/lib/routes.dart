// lib/routes.dart
import 'package:flutter/material.dart';

// Import your pages (adjust paths as necessary)
import 'Views/home.dart';
import 'Views/about.dart';
import 'Views/contact.dart';
import 'Views/download.dart';
import 'Views/myteam.dart';
import 'Views/playbook.dart';
import 'Views/film.dart';
import 'Views/analytics.dart';
import 'Views/gameplan.dart';
import 'Views/account.dart';

class AppRoutes {
  // Define route names as static constants if you wish.
  static const String home = '/';
  static const String about = '/about';
  static const String contact = '/contact';
  static const String download = '/download';
  static const String myteam = '/myteam';
  static const String playbook = '/playbook';
  static const String film = '/film';
  static const String analytics = '/analytics';
  static const String gameplan = '/gameplan';
  static const String account = '/account';

  // Returns a map of routes to be used in MaterialApp.
  static Map<String, WidgetBuilder> getRoutes() {
    return {
      home: (context) => HomePage(),
      about: (context) => AboutPage(),
      contact: (context) => ContactPage(),
      download: (context) => DownloadPage(),
      myteam: (context) => MyTeamPage(),
      playbook: (context) => PlaybookPage(),
      film: (context) => FilmPage(),
      analytics: (context) => AnalyticsPage(),
      gameplan: (context) => GameplanPage(),
      account: (context) => AccountPage(),
    };
  }
}
