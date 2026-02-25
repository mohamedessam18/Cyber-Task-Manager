import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../themes/cyber_theme.dart';
import '../widgets/animated_background.dart';
import '../widgets/neon_button.dart';
import '../widgets/neon_input.dart';
import 'main_navigation.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;

  late AnimationController _glitchController;

  @override
  void initState() {
    super.initState();
    _glitchController = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _glitchController.dispose();
    super.dispose();
  }

  void _login() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);

      // Simulate login delay
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        setState(() => _isLoading = false);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MainNavigation()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo/Icon
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [CyberTheme.neonCyan, CyberTheme.neonPurple],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: CyberTheme.neonCyan.withValues(alpha: 0.5),
                            blurRadius: 30,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.security,
                        color: Colors.black,
                        size: 50,
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 600.ms)
                        .scale(delay: 200.ms, duration: 500.ms),

                    const SizedBox(height: 32),

                    // Title
                    Text(
                      'CYBER TASK',
                      style: CyberTheme.cyberText.copyWith(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: CyberTheme.neonCyan,
                        shadows: CyberTheme.neonGlow(CyberTheme.neonCyan, blur: 20),
                        letterSpacing: 8,
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 400.ms, duration: 500.ms)
                        .slideY(begin: -0.3, end: 0, delay: 400.ms),

                    Text(
                      'MANAGER v2.0',
                      style: CyberTheme.hackerText.copyWith(
                        fontSize: 14,
                        color: CyberTheme.neonGreen,
                        letterSpacing: 4,
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 600.ms, duration: 400.ms),

                    const SizedBox(height: 48),

                    // Login Card
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          colors: [
                            CyberTheme.darkGrey.withValues(alpha: 0.9),
                            CyberTheme.midGrey.withValues(alpha: 0.5),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        border: Border.all(
                          color: CyberTheme.neonCyan.withValues(alpha: 0.3),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: CyberTheme.neonCyan.withValues(alpha: 0.2),
                            blurRadius: 30,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // Username field
                          NeonInput(
                            label: 'USERNAME',
                            hint: 'Enter your hacker alias',
                            controller: _usernameController,
                            prefixIcon: Icons.person_outline,
                            validator: (value) {
                              if (value?.isEmpty ?? true) {
                                return 'Username required';
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 20),

                          // Password field
                          NeonInput(
                            label: 'PASSWORD',
                            hint: 'Enter access code',
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            prefixIcon: Icons.lock_outline,
                            suffixIcon: _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                            onSuffixTap: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                            validator: (value) {
                              if (value?.isEmpty ?? true) {
                                return 'Password required';
                              }
                              if ((value?.length ?? 0) < 4) {
                                return 'Min 4 characters';
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 32),

                          // Login button
                          NeonButton(
                            text: 'INITIALIZE SESSION',
                            onPressed: _login,
                            isLoading: _isLoading,
                            width: double.infinity,
                            height: 56,
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 800.ms, duration: 500.ms)
                        .slideY(begin: 0.3, end: 0, delay: 800.ms),

                    const SizedBox(height: 24),

                    // Mock credentials hint
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: CyberTheme.neonYellow.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: CyberTheme.neonYellow.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: CyberTheme.neonYellow.withValues(alpha: 0.8),
                            size: 16,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'MOCK: Any credentials work',
                            style: CyberTheme.hackerText.copyWith(
                              color: CyberTheme.neonYellow.withValues(alpha: 0.8),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 1000.ms, duration: 400.ms),

                    const SizedBox(height: 32),

                    // Decorative elements
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildDecorativeDot(CyberTheme.neonCyan),
                        const SizedBox(width: 8),
                        _buildDecorativeDot(CyberTheme.neonPurple),
                        const SizedBox(width: 8),
                        _buildDecorativeDot(CyberTheme.neonGreen),
                        const SizedBox(width: 8),
                        _buildDecorativeDot(CyberTheme.neonPink),
                      ],
                    )
                        .animate()
                        .fadeIn(delay: 1200.ms, duration: 400.ms),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDecorativeDot(Color color) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.8),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
    );
  }
}

