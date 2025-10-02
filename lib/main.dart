import 'package:flutter/material.dart';

void main() {
  runApp(const SmartrApp());
}

class SmartrApp extends StatelessWidget {
  const SmartrApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SmartrPage(),
    );
  }
}

class SmartrPage extends StatelessWidget {
  const SmartrPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade700,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.green.shade800,
              Colors.green.shade600,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Title
                Text(
                  "Smartr",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),

                // Circle image
                CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage("assets/person.png"),
                  // Replace with NetworkImage or your own image
                  backgroundColor: Colors.transparent,
                ),
                const SizedBox(height: 24),

                // Subtitle
                Text(
                  "Fresh look, same login.",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),

                // Info texts with icons
                _infoRow(Icons.swap_vert, "SmartRecruiters candidate portal is now Smartr."),
                const SizedBox(height: 16),
                _infoRow(Icons.login, "Enter the same login info used for your SmartrProfile."),
                const SizedBox(height: 16),
                _infoRow(Icons.refresh, "If login details were saved, you may need to re-save."),
                const SizedBox(height: 40),

                // Bottom text
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Why Smartr? Read here",
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ),
                const SizedBox(height: 20),

                // Get started button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade200,
                      foregroundColor: Colors.black87,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "GET STARTED",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.white, size: 22),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(color: Colors.white, fontSize: 15),
          ),
        ),
      ],
    );
  }
}
