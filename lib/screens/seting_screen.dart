import 'package:bluetooth_chat_sederhana/provider/app_seting_provider.dart';
import 'package:bluetooth_chat_sederhana/provider/user_profile_provider.dart';
import 'package:bluetooth_chat_sederhana/untils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  String _appVersion = '';

  @override
  void initState() {
    super.initState();
    _loadAppVersion();
  }

  Future<void> _loadAppVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      _appVersion = packageInfo.version;
    });
  }

  void _showThemeDialog() {
    final currentTheme = ref.read(appSettingsProvider).themeMode;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: const Text(
          'Theme',
          style: TextStyle(color: AppColors.textPrimary),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildThemeOption(
              'System default',
              ThemeMode.system,
              currentTheme,
            ),
            _buildThemeOption(
              'Light',
              ThemeMode.light,
              currentTheme,
            ),
            _buildThemeOption(
              'Dark',
              ThemeMode.dark,
              currentTheme,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(color: AppColors.accent)),
          ),
        ],
      ),
    );
  }

  Widget _buildThemeOption(String title, ThemeMode mode, ThemeMode current) {
    return RadioListTile<ThemeMode>(
      title: Text(
        title,
        style: const TextStyle(color: AppColors.textPrimary),
      ),
      value: mode,
      groupValue: current,
      activeColor: AppColors.accent,
      onChanged: (value) {
        if (value != null) {
          ref.read(appSettingsProvider.notifier).setThemeMode(value);
          Navigator.pop(context);
        }
      },
    );
  }

  String _getThemeLabel(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.system:
        return 'System default';
      case ThemeMode.light:
        return 'Light';
      case ThemeMode.dark:
        return 'Dark';
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(appSettingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          // Appearance Section
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Appearance',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.palette, color: AppColors.accent),
            title: const Text(
              'Theme',
              style: TextStyle(color: AppColors.textPrimary),
            ),
            subtitle: Text(
              _getThemeLabel(settings.themeMode),
              style: const TextStyle(color: AppColors.textSecondary),
            ),
            trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            onTap: _showThemeDialog,
          ),

          const Divider(height: 1, color: AppColors.surfaceColor),

          // About Section
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'About',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.privacy_tip, color: AppColors.accent),
            title: const Text(
              'Privacy Policy',
              style: TextStyle(color: AppColors.textPrimary),
            ),
            trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            onTap: () {
              // TODO: Open privacy policy
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Privacy Policy - Coming soon')),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.description, color: AppColors.accent),
            title: const Text(
              'Terms of Use',
              style: TextStyle(color: AppColors.textPrimary),
            ),
            trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            onTap: () {
              // TODO: Open terms of use
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Terms of Use - Coming soon')),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.support, color: AppColors.accent),
            title: const Text(
              'Contact Support',
              style: TextStyle(color: AppColors.textPrimary),
            ),
            trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            onTap: () {
              // TODO: Open contact support
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Contact Support - Coming soon')),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.info, color: AppColors.accent),
            title: const Text(
              'App Version',
              style: TextStyle(color: AppColors.textPrimary),
            ),
            subtitle: Text(
              _appVersion.isNotEmpty ? _appVersion : '1.0.0',
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          ),

          const Divider(height: 1, color: AppColors.surfaceColor),

          // Data Section
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Data',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.delete_forever, color: AppColors.error),
            title: const Text(
              'Clear Chat History',
              style: TextStyle(color: AppColors.error),
            ),
            onTap: () {
              _showClearHistoryDialog();
            },
          ),
        ],
      ),
    );
  }

  void _showClearHistoryDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: const Text(
          'Clear Chat History',
          style: TextStyle(color: AppColors.textPrimary),
        ),
        content: const Text(
          'Are you sure you want to delete all chat history? This action cannot be undone.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: AppColors.textSecondary)),
          ),
          TextButton(
            onPressed: () async {
              await ref.read(storageServiceProvider).clearAllChats();
              if (mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Chat history cleared')),
                );
              }
            },
            child: const Text('Delete', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}