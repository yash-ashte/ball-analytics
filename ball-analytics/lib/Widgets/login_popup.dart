import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'YOUR_SUPABASE_URL',
    anonKey: 'YOUR_SUPABASE_ANON_KEY',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Authentication',
      theme: ThemeData(primarySwatch: Colors.blue),
      routes: {
        '/': (context) => const HomePage(),
        '/myteam': (context) => const MyTeamPage(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Welcome')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => showLoginDialog(context),
          child: const Text('Login / Register'),
        ),
      ),
    );
  }
}

class MyTeamPage extends StatelessWidget {
  const MyTeamPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Team')),
      body: const Center(child: Text('Welcome to your team!')),
    );
  }
}

/// **Reusable Function: Show SnackBar**
void showSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

/// **Login Dialog**
void showLoginDialog(BuildContext context) {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Login', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email')),
            TextField(controller: passwordController, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  showRecoveryDialog(context);
                },
                child: const Text('Forgot Password?', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  showRegisterDialog(context);
                },
                child: const Text("Don't Have an Account? Register Here.", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              loginUser(context, emailController.text.trim(), passwordController.text.trim());
            },
            child: const Text('Login'),
          ),
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
        ],
      );
    },
  );
}

/// **Register Dialog**
void showRegisterDialog(BuildContext context) {
  TextEditingController emailController = TextEditingController();
  TextEditingController organizationController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Register', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email')),
            TextField(controller: organizationController, decoration: const InputDecoration(labelText: 'Organization')),
            TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name')),
            TextField(controller: passwordController, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
            TextField(controller: confirmPasswordController, decoration: const InputDecoration(labelText: 'Confirm Password'), obscureText: true),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              registerUser(
                context,
                emailController.text.trim(),
                organizationController.text.trim(),
                nameController.text.trim(),
                passwordController.text.trim(),
                confirmPasswordController.text.trim(),
              );
            },
            child: const Text('Register'),
          ),
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
        ],
      );
    },
  );
}

/// **Password Recovery Dialog**
void showRecoveryDialog(BuildContext context) {
  TextEditingController emailController = TextEditingController();

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Password Recovery'),
        content: TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email')),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              showSnackBar(context, 'Recovery email sent!');
            },
            child: const Text('Send Email'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              showLoginDialog(context);
            },
            child: const Text('Return to Login'),
          ),
        ],
      );
    },
  );
}

/// **Register User**
Future<void> registerUser(
  BuildContext context,
  String email,
  String organization,
  String name,
  String password,
  String confirmPassword,
) async {
  final supabase = Supabase.instance.client;

  if (email.isEmpty || organization.isEmpty || name.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
    showSnackBar(context, "All fields are required!");
    return;
  }

  if (password != confirmPassword) {
    showSnackBar(context, "Passwords do not match!");
    return;
  }

  try {
    final response = await supabase.auth.signUp(email: email, password: password);
    final user = response.user;

    if (user == null) throw Exception("User creation failed.");

    await supabase.from('profiles').insert({
      'id': user.id,
      'email': email,
      'organization': organization,
      'name': name,
      'created_at': DateTime.now().toIso8601String(),
    });

    showVerificationDialog(context, email);
  } catch (e) {
    showSnackBar(context, "Error: ${e.toString()}");
  }
}

/// **Login User**
Future<void> loginUser(BuildContext context, String email, String password) async {
  final supabase = Supabase.instance.client;

  if (email.isEmpty || password.isEmpty) {
    showSnackBar(context, "Email and password cannot be empty!");
    return;
  }

  try {
    final response = await supabase.auth.signInWithPassword(email: email, password: password);
    final user = response.user;

    if (user == null) throw Exception("Invalid credentials.");

    showSnackBar(context, "Welcome back, $email!");

    Navigator.pop(context);
    Navigator.pushReplacementNamed(context, '/myteam');
  } catch (e) {
    showSnackBar(context, "Login failed: ${e.toString()}");
  }
}

/// **Verification Dialog**
void showVerificationDialog(BuildContext context, String email) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Verify Your Email'),
        content: Text("A verification email has been sent to $email."),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))],
      );
    },
  );
}
