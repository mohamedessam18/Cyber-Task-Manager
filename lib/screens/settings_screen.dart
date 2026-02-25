import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../providers/theme_provider.dart';
import '../themes/cyber_theme.dart';
import '../widgets/animated_background.dart';
import '../widgets/cyber_app_bar.dart';
import '../widgets/neon_button.dart';
import 'login_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CyberAppBar(
        title: 'SYSTEM SETTINGS',
      ),
      body: AnimatedBackground(
        child: SafeArea(
          child: Consumer2<ThemeProvider, TaskProvider>(
            builder: (context, themeProvider, taskProvider, child) {
              return ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  // Profile Section
                  _buildSectionHeader('OPERATOR PROFILE'),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        colors: [
                          CyberTheme.darkGrey.withValues(alpha: 0.9),
                          CyberTheme.midGrey.withValues(alpha: 0.4),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(
                        color: CyberTheme.neonCyan.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              colors: [CyberTheme.neonCyan, CyberTheme.neonPurple],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: CyberTheme.neonCyan.withValues(alpha: 0.4),
                                blurRadius: 20,
                                spreadRadius: 3,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.person,
                            color: Colors.black,
                            size: 35,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'OPERATOR_01',
                                style: CyberTheme.cyberText.copyWith(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Level 5 Clearance',
                                style: CyberTheme.hackerText.copyWith(
                                  color: CyberTheme.neonGreen,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: CyberTheme.neonCyan.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(
                                    color: CyberTheme.neonCyan.withValues(alpha: 0.4),
                                    width: 1,
                                  ),
                                ),
                                child: Text(
                                  'ONLINE',
                                  style: CyberTheme.hackerText.copyWith(
                                    color: CyberTheme.neonCyan,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 400.ms)
                      .slideY(begin: -0.2, end: 0),

                  const SizedBox(height: 28),

                  // Appearance Settings
                  _buildSectionHeader('VISUAL INTERFACE'),
                  const SizedBox(height: 16),
                  _buildSettingCard(
                    children: [
                      _buildSwitchTile(
                        icon: Icons.dark_mode,
                        iconColor: CyberTheme.neonPurple,
                        title: 'Dark Mode',
                        subtitle: 'Enable dark interface theme',
                        value: themeProvider.isDarkMode,
                        onChanged: (value) {
                          themeProvider.toggleDarkMode();
                        },
                      ),
                      _buildDivider(),
                      _buildSwitchTile(
                        icon: Icons.lightbulb_outline,
                        iconColor: CyberTheme.neonCyan,
                        title: 'Neon Effects',
                        subtitle: 'Enable glowing neon UI elements',
                        value: themeProvider.isNeonMode,
                        onChanged: (value) {
                          themeProvider.toggleNeonMode();
                        },
                      ),
                    ],
                  )
                      .animate()
                      .fadeIn(delay: 100.ms, duration: 400.ms),

                  const SizedBox(height: 28),

                  // Glow Intensity
                  _buildSectionHeader('GLOW INTENSITY'),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: CyberTheme.darkGrey.withValues(alpha: 0.8),
                      border: Border.all(
                        color: CyberTheme.neonCyan.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'MIN',
                              style: CyberTheme.hackerText.copyWith(
                                color: Colors.white38,
                                fontSize: 10,
                              ),
                            ),
                            Text(
                              '${(themeProvider.glowIntensity * 100).toInt()}%',
                              style: CyberTheme.hackerText.copyWith(
                                color: CyberTheme.neonCyan,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'MAX',
                              style: CyberTheme.hackerText.copyWith(
                                color: Colors.white38,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            activeTrackColor: CyberTheme.neonCyan,
                            inactiveTrackColor: CyberTheme.midGrey,
                            thumbColor: CyberTheme.neonCyan,
                            overlayColor: CyberTheme.neonCyan.withValues(alpha: 0.2),
                            trackHeight: 4,
                            thumbShape: const RoundSliderThumbShape(
                              enabledThumbRadius: 10,
                            ),
                          ),
                          child: Slider(
                            value: themeProvider.glowIntensity,
                            min: 0,
                            max: 2,
                            divisions: 20,
                            onChanged: (value) {
                              themeProvider.setGlowIntensity(value);
                            },
                          ),
                        ),
                      ],
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 200.ms, duration: 400.ms),

                  const SizedBox(height: 28),

                  // Accent Color
                  _buildSectionHeader('ACCENT COLOR'),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: CyberTheme.darkGrey.withValues(alpha: 0.8),
                      border: Border.all(
                        color: CyberTheme.neonCyan.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: ThemeProvider.accentColors.entries.map((entry) {
                        final isSelected = themeProvider.selectedAccentColor == entry.key;
                        return GestureDetector(
                          onTap: () {
                            themeProvider.setAccentColor(entry.key);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: entry.value,
                              border: Border.all(
                                color: isSelected ? Colors.white : Colors.transparent,
                                width: 3,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: entry.value.withValues(alpha: isSelected ? 0.6 : 0.3),
                                  blurRadius: isSelected ? 15 : 8,
                                  spreadRadius: isSelected ? 3 : 1,
                                ),
                              ],
                            ),
                            child: isSelected
                                ? const Icon(
                                    Icons.check,
                                    color: Colors.black,
                                    size: 24,
                                  )
                                : null,
                          ),
                        );
                      }).toList(),
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 300.ms, duration: 400.ms),

                  const SizedBox(height: 28),

                  // Data Management
                  _buildSectionHeader('DATA MANAGEMENT'),
                  const SizedBox(height: 16),
                  _buildSettingCard(
                    children: [
                      _buildActionTile(
                        icon: Icons.refresh,
                        iconColor: CyberTheme.neonGreen,
                        title: 'Reset Sample Data',
                        subtitle: 'Restore default task operations',
                        onTap: () {
                          taskProvider.resetToSampleData();
                          _showSnackBar(context, 'Sample data restored');
                        },
                      ),
                      _buildDivider(),
                      _buildActionTile(
                        icon: Icons.delete_forever,
                        iconColor: CyberTheme.neonRed,
                        title: 'Clear All Data',
                        subtitle: 'Delete all tasks permanently',
                        onTap: () {
                          _showClearDataDialog(context, taskProvider);
                        },
                      ),
                    ],
                  )
                      .animate()
                      .fadeIn(delay: 400.ms, duration: 400.ms),

                  const SizedBox(height: 28),

                  // App Info
                  _buildSectionHeader('SYSTEM INFO'),
                  const SizedBox(height: 16),
                  _buildSettingCard(
                    children: [
                      _buildInfoTile(
                        icon: Icons.info_outline,
                        iconColor: CyberTheme.neonCyan,
                        title: 'Version',
                        value: 'v2.0.0 (MOCK)',
                      ),
                      _buildDivider(),
                      _buildInfoTile(
                        icon: Icons.code,
                        iconColor: CyberTheme.neonPurple,
                        title: 'Build',
                        value: 'Flutter 3.x',
                      ),
                      _buildDivider(),
                      _buildInfoTile(
                        icon: Icons.storage,
                        iconColor: CyberTheme.neonGreen,
                        title: 'Total Tasks',
                        value: taskProvider.totalTasks.toString(),
                      ),
                    ],
                  )
                      .animate()
                      .fadeIn(delay: 500.ms, duration: 400.ms),

                  const SizedBox(height: 32),

                  // Logout Button
                  NeonButton(
                    text: 'TERMINATE SESSION',
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                        (route) => false,
                      );
                    },
                    color: CyberTheme.neonRed,
                    width: double.infinity,
                    height: 56,
                    icon: Icons.logout,
                  )
                      .animate()
                      .fadeIn(delay: 600.ms, duration: 400.ms),

                  const SizedBox(height: 20),

                  // Footer
                  Center(
                    child: Text(
                      'CYBER TASK MANAGER v2.0\nMOCK PROJECT - FOR DEMONSTRATION ONLY',
                      textAlign: TextAlign.center,
                      style: CyberTheme.hackerText.copyWith(
                        color: Colors.white24,
                        fontSize: 10,
                      ),
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 700.ms, duration: 400.ms),

                  const SizedBox(height: 20),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 20,
          decoration: BoxDecoration(
            color: CyberTheme.neonCyan,
            borderRadius: BorderRadius.circular(2),
            boxShadow: [
              BoxShadow(
                color: CyberTheme.neonCyan.withValues(alpha: 0.6),
                blurRadius: 8,
                spreadRadius: 1,
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: CyberTheme.hackerText.copyWith(
            color: CyberTheme.neonCyan,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingCard({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: CyberTheme.darkGrey.withValues(alpha: 0.8),
        border: Border.all(
          color: CyberTheme.neonCyan.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 22,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: CyberTheme.hackerText.copyWith(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: CyberTheme.bodyText.copyWith(
                    color: Colors.white54,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeThumbColor: CyberTheme.neonCyan,
            activeTrackColor: CyberTheme.neonCyan.withValues(alpha: 0.3),
            inactiveThumbColor: Colors.white54,
            inactiveTrackColor: CyberTheme.midGrey,
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: 22,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: CyberTheme.hackerText.copyWith(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: CyberTheme.bodyText.copyWith(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: iconColor.withValues(alpha: 0.6),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 22,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: CyberTheme.hackerText.copyWith(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: iconColor.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Text(
              value,
              style: CyberTheme.hackerText.copyWith(
                color: iconColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      color: CyberTheme.neonCyan.withValues(alpha: 0.1),
      height: 1,
      indent: 16,
      endIndent: 16,
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: CyberTheme.hackerText.copyWith(
            color: CyberTheme.neonGreen,
          ),
        ),
        backgroundColor: CyberTheme.darkGrey,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(
            color: CyberTheme.neonGreen.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
      ),
    );
  }

  void _showClearDataDialog(BuildContext context, TaskProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: CyberTheme.darkGrey,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: CyberTheme.neonRed.withValues(alpha: 0.5),
            width: 1,
          ),
        ),
        title: Text(
          'CONFIRM DATA PURGE',
          style: CyberTheme.cyberText.copyWith(
            color: CyberTheme.neonRed,
            fontSize: 18,
          ),
        ),
        content: Text(
          'This will permanently delete all task operations. This action cannot be undone.',
          style: CyberTheme.bodyText.copyWith(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'CANCEL',
              style: CyberTheme.hackerText.copyWith(
                color: Colors.white54,
              ),
            ),
          ),
          NeonButton(
            text: 'PURGE DATA',
            color: CyberTheme.neonRed,
            onPressed: () {
              provider.clearAllTasks();
              Navigator.pop(context);
              _showSnackBar(context, 'All data purged');
            },
          ),
        ],
      ),
    );
  }
}

