import 'dart:io';
import 'package:bluetooth_chat_sederhana/screens/edit_profile_screend.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider/user_profile_provider.dart';
import '../untils/app_colors.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const EditProfileScreen()),
              );
            },
          ),
        ],
      ),

      body: FutureBuilder(
        future: ref.read(storageServiceProvider).getDeviceName(),
        builder: (context, snap) {
          final deviceName = snap.data ?? '';

          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 20),

                // PHOTO
                CircleAvatar(
                  radius: 80,
                  backgroundColor: AppColors.fromHex(profile.colorHex),
                  backgroundImage: profile.photoPath != null
                      ? FileImage(File(profile.photoPath!))
                      : null,
                  child: profile.photoPath == null
                      ? Text(
                          profile.name.isNotEmpty
                              ? profile.name[0].toUpperCase()
                              : '',
                          style: const TextStyle(
                            fontSize: 64,
                            color: Colors.white,
                          ),
                        )
                      : null,
                ),

                const SizedBox(height: 40),

                // Name
                Align(
                  alignment: Alignment.centerLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Name",
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          )),
                      const SizedBox(height: 4),
                      Text(
                        profile.name,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // DEVICE
                Align(
                  alignment: Alignment.centerLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Device",
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          )),
                      const SizedBox(height: 4),
                      Text(
                        deviceName,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
