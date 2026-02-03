import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'pages/login_page.dart';
import 'pages/profile_page.dart';
import 'pages/prediction_page.dart';
import 'pages/settings_page.dart';
import 'pages/historique_page.dart';
import 'pages/chatbot_page.dart';
import 'pages/dashboard_page.dart';
import 'theme_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ImagesAiPredictor',
      themeMode: themeProvider.themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A237E),
          primary: const Color(0xFF1A237E),
          secondary: const Color(0xFF0D47A1),
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8FAFF),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
              color: Color(0xFF1A237E),
              fontSize: 20,
              fontWeight: FontWeight.bold),
          iconTheme: IconThemeData(color: Color(0xFF1A237E)),
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          color: Colors.white,
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF38B2AC),
          brightness: Brightness.dark,
          primary: const Color(0xFF38B2AC),
          surface: const Color(0xFF1E293B),
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          color: const Color(0xFF1E293B),
        ),
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        if (settings.name == '/prediction') {
          final args = settings.arguments as File?;
          return MaterialPageRoute(
            builder: (context) {
              return PredictionPage(image: args);
            },
          );
        }
        if (settings.name == '/chatbot') {
          debugPrint(
              'Navigating to Chatbot with arguments: ${settings.arguments}');
          final args = settings.arguments is Map<String, dynamic>
              ? settings.arguments as Map<String, dynamic>
              : null;
          return MaterialPageRoute(
            builder: (context) {
              return ChatbotPage(
                prediction: args?['prediction'],
                confidence: args?['confidence'],
              );
            },
          );
        }
        return null;
      },
      routes: {
        '/': (context) => const LoginPage(),
        '/profile': (context) => const ProfilePage(),
        '/settings': (context) => const SettingsPage(),
        '/historique': (context) => const HistoriquePage(),
        '/dashboard': (context) => const DashboardPage(),
      },
    );
  }
}
