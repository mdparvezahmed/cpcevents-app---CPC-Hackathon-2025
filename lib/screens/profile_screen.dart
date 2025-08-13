import 'package:cpcevents/screens/auth/update_profile_screen.dart';
import 'package:cpcevents/screens/auth/change_password_screen.dart';
// Flutter imports
import 'package:flutter/material.dart';
import 'dart:io';

// Third-party imports
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';

// Project imports
import 'package:cpcevents/services/firebase_auth_service.dart';
import 'package:cpcevents/services/firebase_storage_service.dart';
import 'package:cpcevents/providers/user_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isUploading = false;

  // --- Logout ---
  Future<void> _logout(BuildContext context) async {
    await FirebaseAuthService().signOut();
    Provider.of<UserProvider>(context, listen: false).clearUser();
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  // --- Change Password ---
  void _changePassword(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ChangePasswordScreen()),
    );
  }

  // --- Profile Photo Upload ---
  Future<void> _pickAndUploadPhoto(
    BuildContext context,
    UserProvider userProvider,
  ) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;
    setState(() {
      _isUploading = true;
    });
    try {
      final file = File(picked.path);
      final url = await FirebaseStorageService().uploadFile(
        'profile_photos/${userProvider.user!.uid}.jpg',
        file,
      );
      await userProvider.updatePhotoUrl(url);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Profile photo updated.')));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: ${e.toString()}')));
    } finally {
      setState(() {
        _isUploading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      if (userProvider.user == null) {
        userProvider.loadUser();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final user = userProvider.user;
    if (user == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 32.0,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // --- Profile Photo Section ---
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 48,
                        backgroundImage:
                            user.photoUrl != null && user.photoUrl!.isNotEmpty
                            ? NetworkImage(user.photoUrl!)
                            : const AssetImage('assets/icons/google.png')
                                  as ImageProvider,
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: _isUploading
                            ? null
                            : () => _pickAndUploadPhoto(context, userProvider),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // --- Name & Email ---
                  Text(
                    user.fullName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    user.email,
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),

                  // --- Update Info Button ---
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const UpdateProfileScreen(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.edit),
                      label: const Text('Edit Info'),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // --- Change Password Button ---
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _changePassword(context),
                      icon: const Icon(Icons.lock_reset),
                      label: const Text('Change Password'),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // --- Logout Button ---
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _logout(context),
                      icon: const Icon(Icons.logout),
                      label: const Text('Logout'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
