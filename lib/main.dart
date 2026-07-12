import 'package:flutter/material.dart';
import 'package:testflutter/core/theme/app_theme.dart';
import 'package:testflutter/features/home/view/home_page.dart';
import 'features/login/view/login_page.dart';
import 'locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MVVM App',
      debugShowCheckedModeBanner: false,
      // Using AppTheme for consistent styling
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
      }
    );
  }
}
