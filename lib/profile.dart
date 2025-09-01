import 'package:flutter/material.dart';
import 'package:personalprofile/auth.dart';

class ProfileScreen extends StatelessWidget {
  final String userName;
  final String userEmail;
  final String userPhoto;

  const ProfileScreen({
    super.key,
    required this.userName,
    required this.userEmail,
    required this.userPhoto,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await AuthService().signOut();
              Navigator.pop(context); // Back to LoginScreen
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Image
            CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(userPhoto),
            ),
            const SizedBox(height: 15),

            // Name & Profession
            Text(
              userName,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              "Flutter Developer", // Hardcoded profession
              style: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            // Contact Info Cards
            Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const Icon(Icons.email, color: Colors.blue),
                title: const Text("Email"),
                subtitle: Text(userEmail),
              ),
            ),

            Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: const ListTile(
                leading: Icon(Icons.phone, color: Colors.green),
                title: Text("Phone"),
                subtitle: Text("+92 300 1234567"), // Hardcoded phone
              ),
            ),

            Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: const ListTile(
                leading: Icon(Icons.location_on, color: Colors.red),
                title: Text("Location"),
                subtitle: Text("Karachi, Pakistan"), // Hardcoded location
              ),
            ),
          ],
        ),
      ),
    );
  }
}
