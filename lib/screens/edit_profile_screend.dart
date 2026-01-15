import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../provider/user_profile_provider.dart';
import '../untils/app_colors.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  late TextEditingController nameController;

  @override
  void initState() {
    super.initState();
    final profile = ref.read(userProfileProvider);
    nameController = TextEditingController(text: profile.name);
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(userProfileProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () {
              ref.read(userProfileProvider.notifier).updateProfile(
                    name: nameController.text.trim().isEmpty
                        ? profile.name
                        : nameController.text.trim(),
                    colorHex: profile.colorHex,
                    photoPath: profile.photoPath,
                  );

              Navigator.pop(context);
            },
          )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),

            GestureDetector(
              onTap: () => _photoMenu(context, ref),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CircleAvatar(
                    radius: 75,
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
                                color: Colors.white, fontSize: 58),
                          )
                        : null,
                  ),

                  // overlay gelap
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withOpacity(0.25),
                    ),
                  ),

                  // camera icon
                  const Icon(Icons.camera_alt, color: Colors.white, size: 40),
                ],
              ),
            ),

            const SizedBox(height: 40),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Your Name",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // bottom sheet menu
  void _photoMenu(BuildContext context, WidgetRef ref) {
    final profile = ref.read(userProfileProvider);

    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text("Ambil Foto"),
              onTap: () async {
                Navigator.pop(context);
                await _pick(ref, ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo),
              title: const Text("Unggah Foto"),
              onTap: () async {
                Navigator.pop(context);
                await _pick(ref, ImageSource.gallery);
              },
            ),
            ListTile(
              enabled: profile.photoPath != null,
              leading: Icon(
                Icons.visibility,
                color: profile.photoPath != null ? Colors.black : Colors.grey,
              ),
              title: Text(
                "Lihat Foto",
                style: TextStyle(
                  color:
                      profile.photoPath != null ? Colors.black : Colors.grey,
                ),
              ),
              onTap: profile.photoPath == null
                  ? null
                  : () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(
                        builder: (_) {
                          return Scaffold(
                            appBar: AppBar(),
                            body: Center(
                              child: Image.file(File(profile.photoPath!)),
                            ),
                          );
                        },
                      ));
                    },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pick(WidgetRef ref, ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source, imageQuality: 85);

    if (picked != null) {
      await ref.read(userProfileProvider.notifier).updatePhoto(picked.path);
      setState(() {});
    }
  }
}
