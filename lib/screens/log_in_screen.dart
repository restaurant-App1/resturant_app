// import 'package:flutter/material.dart';
// import 'package:restorant/screens/home_page_screen.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _buttonController;
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     // Button animation controller
//     _buttonController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 200),
//     );
//   }

//   @override
//   void dispose() {
//     _buttonController.dispose();
//     emailController.dispose();
//     passwordController.dispose();
//     super.dispose();
//   }

//   // Email Validation Function (Your original function)
//   bool isValidEmail(String email) {
//     final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
//     return emailRegex.hasMatch(email);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // Animated Background with Food Image
//       body: Stack(
//         children: [
//           // Background Image with Parallax Effect
//           AnimatedContainer(
//             duration: const Duration(seconds: 3),
//             curve: Curves.easeInOut,
//             decoration: const BoxDecoration(
//               image: DecorationImage(
//                 image: AssetImage(
//                     'images/resturant.jpg'), // Your food/restaurant image
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ),
//           // Gradient Overlay for Better Text Visibility
//           Container(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: [
//                   Colors.black.withOpacity(0.7),
//                   Colors.black.withOpacity(0.4),
//                   Colors.transparent,
//                 ],
//               ),
//             ),
//           ),
//           // Main Content
//           SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.all(24.0),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   // Animated Logo/Title
//                   TweenAnimationBuilder<double>(
//                     duration: const Duration(milliseconds: 1000),
//                     tween: Tween(begin: 0.0, end: 1.0),
//                     builder: (context, value, child) {
//                       return Opacity(
//                         opacity: value,
//                         child: Transform.translate(
//                           offset: Offset(0, 30 * (1 - value)),
//                           child: child,
//                         ),
//                       );
//                     },
//                     child: const Column(
//                       children: [
//                         Icon(
//                           Icons.restaurant_menu,
//                           size: 60,
//                           color: Colors.white,
//                         ),
//                         SizedBox(height: 16),
//                         Text(
//                           "Food_O_Kool",
//                           style: TextStyle(
//                             fontSize: 32,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                             letterSpacing: 1.5,
//                           ),
//                         ),
//                         Text(
//                           "Welcome Back!",
//                           style: TextStyle(
//                             fontSize: 16,
//                             color: Colors.white70,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 40),

//                   // Animated Email Field with Circular Edge
//                   TweenAnimationBuilder<double>(
//                     duration: const Duration(milliseconds: 800),
//                     tween: Tween(begin: 0.0, end: 1.0),
//                     builder: (context, value, child) {
//                       return Opacity(
//                         opacity: value,
//                         child: Transform.translate(
//                           offset: Offset(0, 20 * (1 - value)),
//                           child: child,
//                         ),
//                       );
//                     },
//                     child: TextField(
//                       controller: emailController,
//                       style: const TextStyle(color: Colors.white),
//                       decoration: InputDecoration(
//                         labelText: "Enter Email",
//                         labelStyle: const TextStyle(color: Colors.white70),
//                         filled: true,
//                         fillColor: Colors.white.withOpacity(0.15),
//                         border: OutlineInputBorder(
//                           borderRadius:
//                               BorderRadius.circular(30), // Circular edges
//                           borderSide: BorderSide.none,
//                         ),
//                         enabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(30),
//                           borderSide:
//                               BorderSide(color: Colors.white.withOpacity(0.3)),
//                         ),
//                         focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(30),
//                           borderSide:
//                               const BorderSide(color: Colors.white, width: 2),
//                         ),
//                         prefixIcon:
//                             const Icon(Icons.email, color: Colors.white70),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),

//                   // Animated Password Field with Circular Edge
//                   TweenAnimationBuilder<double>(
//                     duration: const Duration(milliseconds: 800),
//                     tween: Tween(begin: 0.0, end: 1.0),
//                     builder: (context, value, child) {
//                       return Opacity(
//                         opacity: value,
//                         child: Transform.translate(
//                           offset: Offset(0, 20 * (1 - value)),
//                           child: child,
//                         ),
//                       );
//                     },
//                     child: TextField(
//                       controller: passwordController,
//                       obscureText: true,
//                       style: const TextStyle(color: Colors.white),
//                       decoration: InputDecoration(
//                         labelText: "Enter Password",
//                         labelStyle: const TextStyle(color: Colors.white70),
//                         filled: true,
//                         fillColor: Colors.white.withOpacity(0.15),
//                         border: OutlineInputBorder(
//                           borderRadius:
//                               BorderRadius.circular(30), // Circular edges
//                           borderSide: BorderSide.none,
//                         ),
//                         enabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(30),
//                           borderSide:
//                               BorderSide(color: Colors.white.withOpacity(0.3)),
//                         ),
//                         focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(30),
//                           borderSide:
//                               const BorderSide(color: Colors.white, width: 2),
//                         ),
//                         prefixIcon:
//                             const Icon(Icons.lock, color: Colors.white70),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 30),

//                   // Animated Circular Button with Press Effect
//                   TweenAnimationBuilder<double>(
//                     duration: const Duration(milliseconds: 800),
//                     tween: Tween(begin: 0.0, end: 1.0),
//                     builder: (context, value, child) {
//                       return Opacity(
//                         opacity: value,
//                         child: Transform.translate(
//                           offset: Offset(0, 20 * (1 - value)),
//                           child: child,
//                         ),
//                       );
//                     },
//                     child: AnimatedBuilder(
//                       animation: _buttonController,
//                       builder: (context, child) {
//                         return Transform.scale(
//                           scale: _buttonController.isAnimating ? 0.95 : 1.0,
//                           child: Material(
//                             elevation: 8,
//                             borderRadius:
//                                 BorderRadius.circular(30), // Circular edges
//                             color: Colors.white,
//                             child: InkWell(
//                               borderRadius: BorderRadius.circular(30),
//                               onTapDown: (_) => _buttonController.forward(),
//                               onTapUp: (_) => _buttonController.reverse(),
//                               onTapCancel: () => _buttonController.reverse(),
//                               onTap: () {
//                                 String enteredEmail =
//                                     emailController.text.trim();
//                                 String enteredPassword =
//                                     passwordController.text.trim();

//                                 // Validate Email (Your original logic)
//                                 if (!isValidEmail(enteredEmail)) {
//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     const SnackBar(
//                                         content: Text(
//                                             "Please enter a valid email.")),
//                                   );
//                                   return;
//                                 }

//                                 // Validate Password (Your original logic)
//                                 if (enteredPassword.isEmpty) {
//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     const SnackBar(
//                                         content:
//                                             Text("Password cannot be empty.")),
//                                   );
//                                   return;
//                                 }

//                                 // Hardcoded admin credentials (Your original logic)
//                                 if (enteredEmail == "admin@example.com" &&
//                                     enteredPassword == "admin123") {
//                                   Navigator.pushReplacement(
//                                     context,
//                                     MaterialPageRoute(
//                                         builder: (context) =>
//                                             const AdminScreen()),
//                                   );
//                                 } else {
//                                   Navigator.pushReplacement(
//                                     context,
//                                     MaterialPageRoute(
//                                         builder: (context) =>
//                                             const HomePageScreen()),
//                                   );
//                                 }
//                               },
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(
//                                     vertical: 16, horizontal: 40),
//                                 child: const Row(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Text(
//                                       "Login",
//                                       style: TextStyle(
//                                         fontSize: 18,
//                                         fontWeight: FontWeight.bold,
//                                         color: Color(0xFF4A90E2),
//                                       ),
//                                     ),
//                                     SizedBox(width: 8),
//                                     Icon(Icons.arrow_forward,
//                                         color: Color(0xFF4A90E2)),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // AdminScreen (Your original code, unchanged)
// class AdminScreen extends StatelessWidget {
//   const AdminScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: const Text('hi admin'),
//       ),
//       body: Container(
//         child: Column(
//           children: [
//             const SizedBox(
//               child: Divider(
//                 color: Colors.grey,
//               ),
//             ),
//             const Text("Welcome, Admin! Here you can manage the app."),
//           ],
//         ),
//       ),
//     );
//   }
// }
//////////////////////////////////////////////////////////////////////////////
library;

import 'package:flutter/material.dart';
import 'package:restorant/screens/home_page_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _buttonController;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _buttonController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
  }

  @override
  void dispose() {
    _buttonController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  bool isValidEmail(String email) {
    final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          AnimatedContainer(
            duration: const Duration(seconds: 3),
            curve: Curves.easeInOut,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('images/resturant.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.7),
                  Colors.black.withOpacity(0.4),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TweenAnimationBuilder<double>(
                    duration: const Duration(milliseconds: 1000),
                    tween: Tween(begin: 0.0, end: 1.0),
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, 30 * (1 - value)),
                          child: child,
                        ),
                      );
                    },
                    child: const Column(
                      children: [
                        Icon(Icons.restaurant_menu,
                            size: 60, color: Colors.white),
                        SizedBox(height: 16),
                        Text(
                          "Food_O_Kool",
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1.5,
                          ),
                        ),
                        Text(
                          "Welcome Back!",
                          style: TextStyle(fontSize: 16, color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  TweenAnimationBuilder<double>(
                    duration: const Duration(milliseconds: 800),
                    tween: Tween(begin: 0.0, end: 1.0),
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, 20 * (1 - value)),
                          child: child,
                        ),
                      );
                    },
                    child: TextField(
                      controller: emailController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: "Enter Email",
                        labelStyle: const TextStyle(color: Colors.white70),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.15),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide:
                              BorderSide(color: Colors.white.withOpacity(0.3)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide:
                              const BorderSide(color: Colors.white, width: 2),
                        ),
                        prefixIcon:
                            const Icon(Icons.email, color: Colors.white70),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TweenAnimationBuilder<double>(
                    duration: const Duration(milliseconds: 800),
                    tween: Tween(begin: 0.0, end: 1.0),
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, 20 * (1 - value)),
                          child: child,
                        ),
                      );
                    },
                    child: TextField(
                      controller: passwordController,
                      obscureText: true,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: "Enter Password",
                        labelStyle: const TextStyle(color: Colors.white70),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.15),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide:
                              BorderSide(color: Colors.white.withOpacity(0.3)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide:
                              const BorderSide(color: Colors.white, width: 2),
                        ),
                        prefixIcon:
                            const Icon(Icons.lock, color: Colors.white70),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  TweenAnimationBuilder<double>(
                    duration: const Duration(milliseconds: 800),
                    tween: Tween(begin: 0.0, end: 1.0),
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, 20 * (1 - value)),
                          child: child,
                        ),
                      );
                    },
                    child: AnimatedBuilder(
                      animation: _buttonController,
                      builder: (context, child) {
                        return Transform.scale(
                          scale: _buttonController.isAnimating ? 0.95 : 1.0,
                          child: Material(
                            elevation: 8,
                            borderRadius: BorderRadius.circular(30),
                            color: Colors.white,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(30),
                              onTapDown: (_) => _buttonController.forward(),
                              onTapUp: (_) => _buttonController.reverse(),
                              onTapCancel: () => _buttonController.reverse(),
                              onTap: () {
                                String enteredEmail =
                                    emailController.text.trim();
                                String enteredPassword =
                                    passwordController.text.trim();

                                if (!isValidEmail(enteredEmail)) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text(
                                            "Please enter a valid email.")),
                                  );
                                  return;
                                }

                                if (enteredPassword.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content:
                                            Text("Password cannot be empty.")),
                                  );
                                  return;
                                }

                                if (enteredEmail == "admin@example.com" &&
                                    enteredPassword == "admin123") {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const AdminScreen()),
                                  );
                                } else {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const HomePageScreen()),
                                  );
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 16, horizontal: 40),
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
                                    Icon(Icons.arrow_forward,
                                        color: Color(0xFF4A90E2)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
} // <--- 🌟 Correctly closed LoginScreen

// 🌟 AdminScreen with a new Drawer for Logout
class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Admin Panel'),
        backgroundColor: const Color(0xFFFF7A00),
        foregroundColor: Colors.white,
      ),
      // 🌟 NEW: Added a Drawer just like the HomePage settings button
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xFFFF7A00),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.admin_panel_settings,
                      size: 60, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    'Admin Dashboard',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.dashboard),
              title: const Text('Dashboard'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const Divider(),
            // 🌟 NEW: Logout Button
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Logout', style: TextStyle(color: Colors.red)),
              onTap: () {
                Navigator.pop(context); // Close drawer
                // Navigate to LoginScreen and clear all previous screens from history
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (Route<dynamic> route) => false,
                );
              },
            ),
          ],
        ),
      ),
      body: Container(
        child: const Column(
          children: [
            SizedBox(
              child: Divider(
                color: Colors.grey,
              ),
            ),
            Text("Welcome, Admin! Here you can manage the app."),
          ],
        ),
      ),
    );
  }
}
