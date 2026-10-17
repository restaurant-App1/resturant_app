import 'package:flutter/material.dart';
import 'package:restorant/screens/admin-screen.dart';
import 'package:restorant/screens/home_page_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Inkwelllogin extends StatefulWidget {
  const Inkwelllogin({
    super.key,
    required this.emailController,
    required this.passwordController,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;

  @override
  State<Inkwelllogin> createState() => _InkwellloginState();
}

class _InkwellloginState extends State<Inkwelllogin>
    with SingleTickerProviderStateMixin {
  late AnimationController _buttonController;

  @override
  void initState() {
    super.initState();
    _buttonController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _buttonController.dispose();
    super.dispose();
  }

  bool isValidEmail(String email) {
    final RegExp emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    return emailRegex.hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(30),
      onTapDown: (_) => _buttonController.forward(),
      onTapUp: (_) => _buttonController.reverse(),
      onTapCancel: () => _buttonController.reverse(),
      onTap: () async {
        String enteredEmail = widget.emailController.text.trim();
        String enteredPassword = widget.passwordController.text.trim();

        if (!isValidEmail(enteredEmail)) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Please enter a valid email.")),
          );
          return;
        }

        if (enteredPassword.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Password cannot be empty.")),
          );
          return;
        }
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('email', enteredEmail);

        if (enteredEmail == "admin@restaurant.com" &&
            enteredPassword == "admin123") {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const AdminScreen()),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomePageScreen()),
          );
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 40),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Login",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4A90E2),
              ),
            ),
            SizedBox(width: 8),
            Icon(Icons.arrow_forward, color: Color(0xFF4A90E2)),
          ],
        ),
      ),
    );
  }
}
