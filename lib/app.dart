import 'package:flutter/material.dart';
import 'config/app_theme.dart';
import 'screens/welcome_screen.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/library_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/lyrics_screen.dart';
import 'screens/now_playing_screen.dart';

class AurevoApp extends StatelessWidget {
  const AurevoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AUREVO',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      initialRoute: '/',
      routes: {
        '/': (_) => const WelcomeScreen(),
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegisterScreen(),
        '/home': (_) => const HomeScreen(),
        '/search': (_) => const SearchScreen(),
        '/library': (_) => const LibraryScreen(),
        '/profile': (_) => const ProfileScreen(),
        '/lyrics': (_) => const LyricsScreen(),
        '/now-playing': (_) => const NowPlayingScreen(),
      },
    );
  }
}
