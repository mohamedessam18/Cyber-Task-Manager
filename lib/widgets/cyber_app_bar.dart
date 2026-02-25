import 'package:flutter/material.dart';
import '../themes/cyber_theme.dart';

class CyberAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final Widget? leading;

  const CyberAppBar({
    super.key,
    required this.title,
    this.actions,
    this.showBackButton = true,
    this.onBackPressed,
    this.leading,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: CyberTheme.darkGrey.withValues(alpha: 0.95),
      elevation: 0,
      centerTitle: true,
      leading: leading ?? (showBackButton && Navigator.canPop(context)
          ? IconButton(
              icon: const Icon(
                Icons.arrow_back_ios,
                color: CyberTheme.neonCyan,
              ),
              onPressed: onBackPressed ?? () => Navigator.pop(context),
            )
          : null),
      title: ShaderMask(
        shaderCallback: (bounds) {
          return const LinearGradient(
            colors: [CyberTheme.neonCyan, CyberTheme.neonGreen],
          ).createShader(bounds);
        },
        child: Text(
          title,
          style: CyberTheme.cyberText.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            shadows: CyberTheme.neonGlow(CyberTheme.neonCyan, blur: 10),
          ),
        ),
      ),
      actions: actions,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              CyberTheme.darkGrey.withValues(alpha: 0.9),
              CyberTheme.midGrey.withValues(alpha: 0.3),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          border: Border(
            bottom: BorderSide(
              color: CyberTheme.neonCyan.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
}

