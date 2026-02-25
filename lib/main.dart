import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/task_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/login_screen.dart';
import 'themes/cyber_theme.dart';

void main() {
  runApp(const CyberTaskManager());
}

class CyberTaskManager extends StatelessWidget {
  const CyberTaskManager({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => TaskProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Cyber Task Manager',
            debugShowCheckedModeBanner: false,
            theme: CyberTheme.darkTheme,
            darkTheme: CyberTheme.darkTheme,
            themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            home: const LoginScreen(),
          );
        },
      ),
    );
  }
}
