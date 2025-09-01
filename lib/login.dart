import 'package:flutter/material.dart';
import 'package:personalprofile/auth.dart';
import 'package:personalprofile/profile.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  Future<void> _handleGoogleLogin(BuildContext context) async {
    final authService = AuthService();
    final account = await authService.signInWithGoogle();

    if (account != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ProfileScreen(
            userName: account.displayName ?? "No Name",
            userEmail: account.email,
            userPhoto: account.photoUrl ??
                "https://cdn-icons-png.flaticon.com/512/3135/3135715.png",
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Google Sign-In failed!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Welcome Back 👋",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            // Google Sign-In Button
            ElevatedButton.icon(
              onPressed: () => _handleGoogleLogin(context),
              icon: Image.network(
                "https://cdn-icons-png.flaticon.com/512/2991/2991148.png",
                height: 24,
              ),
              label: const Text("Continue with Google"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                minimumSize: const Size(250, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Other sign-in (UI only)
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.email, color: Colors.blue),
              label: const Text("Continue with Email"),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(250, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.phone, color: Colors.green),
              label: const Text("Continue with Phone"),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(250, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
