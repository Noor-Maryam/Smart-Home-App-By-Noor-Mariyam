import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../utils/home_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;
  bool _autoModeEnabled = false;
  String _selectedLanguage = 'English';
  String _selectedTemperatureUnit = 'Celsius';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final homeProvider = Provider.of<HomeProvider>(context);

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: isDark ? AppColors.textWhite : AppColors.textPrimary,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Settings',
          style: TextStyle(
            color: isDark ? AppColors.textWhite : AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Appearance Section
            _buildSectionTitle('Appearance', isDark),
            const SizedBox(height: 16),
            _buildSettingsCard(
              isDark,
              children: [
                _buildSwitchItem(
                  icon: Icons.dark_mode,
                  title: 'Dark Mode',
                  subtitle: 'Use dark theme',
                  value: homeProvider.isDarkMode,
                  onChanged: (value) => homeProvider.toggleDarkMode(),
                  isDark: isDark,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Notifications Section
            _buildSectionTitle('Notifications', isDark),
            const SizedBox(height: 16),
            _buildSettingsCard(
              isDark,
              children: [
                _buildSwitchItem(
                  icon: Icons.notifications,
                  title: 'Push Notifications',
                  subtitle: 'Receive alerts and updates',
                  value: _notificationsEnabled,
                  onChanged: (value) {
                    setState(() => _notificationsEnabled = value);
                  },
                  isDark: isDark,
                ),
                _buildDivider(),
                _buildSwitchItem(
                  icon: Icons.volume_up,
                  title: 'Sound',
                  subtitle: 'Play notification sounds',
                  value: _soundEnabled,
                  onChanged: (value) {
                    setState(() => _soundEnabled = value);
                  },
                  isDark: isDark,
                ),
                _buildDivider(),
                _buildSwitchItem(
                  icon: Icons.vibration,
                  title: 'Vibration',
                  subtitle: 'Vibrate on notifications',
                  value: _vibrationEnabled,
                  onChanged: (value) {
                    setState(() => _vibrationEnabled = value);
                  },
                  isDark: isDark,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Home Automation Section
            _buildSectionTitle('Home Automation', isDark),
            const SizedBox(height: 16),
            _buildSettingsCard(
              isDark,
              children: [
                _buildSwitchItem(
                  icon: Icons.auto_awesome,
                  title: 'Auto Mode',
                  subtitle: 'Automatically control devices based on time',
                  value: _autoModeEnabled,
                  onChanged: (value) {
                    setState(() => _autoModeEnabled = value);
                  },
                  isDark: isDark,
                ),
                _buildDivider(),
                _buildListTileItem(
                  icon: Icons.thermostat,
                  title: 'Temperature Unit',
                  subtitle: _selectedTemperatureUnit,
                  onTap: () => _showTemperatureUnitPicker(isDark),
                  isDark: isDark,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // General Section
            _buildSectionTitle('General', isDark),
            const SizedBox(height: 16),
            _buildSettingsCard(
              isDark,
              children: [
                _buildListTileItem(
                  icon: Icons.language,
                  title: 'Language',
                  subtitle: _selectedLanguage,
                  onTap: () => _showLanguagePicker(isDark),
                  isDark: isDark,
                ),
                _buildDivider(),
                _buildListTileItem(
                  icon: Icons.storage,
                  title: 'Clear Cache',
                  subtitle: 'Free up storage space',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Cache cleared successfully!'),
                        backgroundColor: AppColors.success,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    );
                  },
                  isDark: isDark,
                ),
                _buildDivider(),
                _buildListTileItem(
                  icon: Icons.restore,
                  title: 'Reset Settings',
                  subtitle: 'Reset to default settings',
                  onTap: () => _showResetConfirmation(isDark),
                  isDark: isDark,
                  iconColor: AppColors.warning,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // About Section
            _buildSectionTitle('About', isDark),
            const SizedBox(height: 16),
            _buildSettingsCard(
              isDark,
              children: [
                _buildListTileItem(
                  icon: Icons.info,
                  title: 'App Version',
                  subtitle: '1.0.0',
                  onTap: null,
                  isDark: isDark,
                ),
                _buildDivider(),
                _buildListTileItem(
                  icon: Icons.description,
                  title: 'Terms of Service',
                  subtitle: 'Read our terms',
                  onTap: () {},
                  isDark: isDark,
                ),
                _buildDivider(),
                _buildListTileItem(
                  icon: Icons.privacy_tip,
                  title: 'Privacy Policy',
                  subtitle: 'Read our privacy policy',
                  onTap: () {},
                  isDark: isDark,
                ),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool isDark) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: isDark ? AppColors.textWhite : AppColors.textPrimary,
      ),
    );
  }

  Widget _buildSettingsCard(bool isDark, {required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSwitchItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required bool isDark,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: AppColors.primary, size: 22),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: isDark ? AppColors.textWhite : AppColors.textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: isDark ? AppColors.textLight : AppColors.textSecondary,
        ),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeThumbColor: AppColors.primary,
      ),
    );
  }

  Widget _buildListTileItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback? onTap,
    required bool isDark,
    Color? iconColor,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: (iconColor ?? AppColors.primary).withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: iconColor ?? AppColors.primary, size: 22),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: isDark ? AppColors.textWhite : AppColors.textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: isDark ? AppColors.textLight : AppColors.textSecondary,
        ),
      ),
      trailing: onTap != null
          ? Icon(
              Icons.chevron_right,
              color: isDark ? AppColors.textLight : AppColors.textLight,
            )
          : null,
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Divider(height: 1, color: AppColors.background.withOpacity(0.5)),
    );
  }

  void _showLanguagePicker(bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.darkCard : AppColors.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textLight,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Select Language',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isDark ? AppColors.textWhite : AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 20),
              _buildLanguageOption('English', isDark),
              _buildLanguageOption('Spanish', isDark),
              _buildLanguageOption('French', isDark),
              _buildLanguageOption('German', isDark),
              _buildLanguageOption('Chinese', isDark),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLanguageOption(String language, bool isDark) {
    final isSelected = _selectedLanguage == language;
    return ListTile(
      title: Text(
        language,
        style: TextStyle(
          color: isDark ? AppColors.textWhite : AppColors.textPrimary,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: isSelected
          ? const Icon(Icons.check, color: AppColors.primary)
          : null,
      onTap: () {
        setState(() => _selectedLanguage = language);
        Navigator.pop(context);
      },
    );
  }

  void _showTemperatureUnitPicker(bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.darkCard : AppColors.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textLight,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Select Temperature Unit',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isDark ? AppColors.textWhite : AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 20),
              _buildTemperatureOption('Celsius', isDark),
              _buildTemperatureOption('Fahrenheit', isDark),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTemperatureOption(String unit, bool isDark) {
    final isSelected = _selectedTemperatureUnit == unit;
    return ListTile(
      title: Text(
        unit,
        style: TextStyle(
          color: isDark ? AppColors.textWhite : AppColors.textPrimary,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: isSelected
          ? const Icon(Icons.check, color: AppColors.primary)
          : null,
      onTap: () {
        setState(() => _selectedTemperatureUnit = unit);
        Navigator.pop(context);
      },
    );
  }

  void _showResetConfirmation(bool isDark) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: isDark ? AppColors.darkCard : AppColors.cardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            'Reset Settings?',
            style: TextStyle(
              color: isDark ? AppColors.textWhite : AppColors.textPrimary,
            ),
          ),
          content: Text(
            'This will reset all settings to their default values. This action cannot be undone.',
            style: TextStyle(
              color: isDark ? AppColors.textLight : AppColors.textSecondary,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: isDark ? AppColors.textLight : AppColors.textSecondary,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                // Reset settings
                setState(() {
                  _notificationsEnabled = true;
                  _soundEnabled = true;
                  _vibrationEnabled = true;
                  _autoModeEnabled = false;
                  _selectedLanguage = 'English';
                  _selectedTemperatureUnit = 'Celsius';
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Settings reset successfully!'),
                    backgroundColor: AppColors.success,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.warning,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Reset'),
            ),
          ],
        );
      },
    );
  }
}
