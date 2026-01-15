import 'dart:io';
import 'package:bluetooth_chat_sederhana/provider/user_profile_provider.dart';
import 'package:bluetooth_chat_sederhana/untils/app_colors.dart';
import 'package:bluetooth_chat_sederhana/untils/constants.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'home_screen.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _nameController = TextEditingController();
  String _selectedColorHex = AppConstants.defaultColorHex;
  String _deviceName = "";
  File? _photoFile;

  @override
  void initState() {
    super.initState();
    _loadDeviceName();
  }

  Future<void> _loadDeviceName() async {
    try {
      final info = await DeviceInfoPlugin().androidInfo;
      _deviceName = "${info.brand} ${info.model}".toUpperCase();
    } catch (_) {
      _deviceName = "Android Device";
    }
    setState(() {});
  }

  /// Show bottom sheet for selecting photo
  void _showPhotoOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text("Ambil foto"),
                onTap: () async {
                  Navigator.pop(context);
                  final picked = await ImagePicker().pickImage(
                    source: ImageSource.camera,
                  );
                  if (picked != null) {
                    setState(() => _photoFile = File(picked.path));
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo),
                title: const Text("Unggah foto"),
                onTap: () async {
                  Navigator.pop(context);
                  final picked = await ImagePicker().pickImage(
                    source: ImageSource.gallery,
                  );
                  if (picked != null) {
                    setState(() => _photoFile = File(picked.path));
                  }
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.remove_red_eye,
                  color: _photoFile == null ? Colors.grey : Colors.white,
                ),
                title: Text(
                  "Lihat foto",
                  style: TextStyle(
                    color: _photoFile == null ? Colors.grey : Colors.white,
                  ),
                ),
                enabled: _photoFile != null,
                onTap: _photoFile == null
                    ? null
                    : () {
                        Navigator.pop(context);
                        showDialog(
                          context: context,
                          builder: (ctx) => Dialog(
                            backgroundColor: Colors.black,
                            child: Image.file(_photoFile!),
                          ),
                        );
                      },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _continue() async {
    final name = _nameController.text.trim();

    if (name.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please enter your name")));
      return;
    }

    // Save profile
    await ref
        .read(userProfileProvider.notifier)
        .updateProfile(
          name: name,
          colorHex: _selectedColorHex,
          photoPath: _photoFile?.path,
        );

    // Save device name (not displayed)
    await ref.read(storageServiceProvider).saveDeviceName(_deviceName);

    // Mark onboarding complete
    await ref.read(storageServiceProvider).setOnboardingComplete(true);

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 30),

              const Text(
                "Welcome to",
                style: TextStyle(fontSize: 20, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 5),
              const Text(
                "Bluetooth Chat",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 50),

              // Avatar + Tap to change
              GestureDetector(
                onTap: _showPhotoOptions,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Foto / Warna + Huruf
                    CircleAvatar(
                      radius: 80,
                      backgroundColor: AppColors.fromHex(_selectedColorHex),
                      backgroundImage: _photoFile != null
                          ? FileImage(_photoFile!)
                          : null,
                      child: _photoFile == null
                          ? Text(
                              _nameController.text.isEmpty
                                  ? ""
                                  : _nameController.text[0].toUpperCase(),
                              style: const TextStyle(
                                fontSize: 64,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            )
                          : null,
                    ),

                    // 🔥 Overlay gelap transparan
                    Container(
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.30), // sedikit gelap
                        shape: BoxShape.circle,
                      ),
                    ),

                    // 📷 Icon kamera
                    const Icon(
                      Icons.camera_alt_rounded,
                      color: Colors.white,
                      size: 40,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Name Input - TIDAK di tengah
              TextField(
                controller: _nameController,
                textAlign: TextAlign.left,
                decoration: InputDecoration(
                  labelText: "Enter your name",
                  prefixIcon: const Icon(Icons.person),
                ),
                maxLength: AppConstants.maxNameLength,
                onChanged: (_) => setState(() {}),
              ),

              const SizedBox(height: 30),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Choose your color",
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: AppColors.avatarColors.map((color) {
                  final hex = AppColors.toHex(color);
                  final selected = hex == _selectedColorHex;

                  return GestureDetector(
                    onTap: () => setState(() => _selectedColorHex = hex),
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: selected
                            ? Border.all(color: Colors.white, width: 3)
                            : null,
                      ),
                      child: selected
                          ? const Icon(Icons.check, color: Colors.white)
                          : null,
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 60),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _continue,
                  child: const Text("Continue"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
