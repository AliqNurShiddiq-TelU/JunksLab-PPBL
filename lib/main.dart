import 'package:flutter/material.dart';
// import 'dart:io';
// import 'package:sqflite/sqflite.dart';
// import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import '/screens/shared/main_navigation.dart';
import '/screens/auth/login_screen.dart';
import '/screens/penyedia/dashboard_screen.dart';
import '/screens/penyedia/riwayat_screen.dart';
import '/screens/penyedia/wallet_screen.dart';

void main() {
  runApp(const JunksLabApp());
}

class JunksLabApp extends StatelessWidget {
  const JunksLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JunksLab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7FAF5),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF006B23),
          primary: const Color(0xFF006B23),
          onPrimary: Colors.white,
          primaryContainer: const Color(0xFF1C8634),
          onPrimaryContainer: const Color(0xFFF7FFF1),
          surface: const Color(0xFFF7FAF5),
          onSurface: const Color(0xFF191C1A),
          onSurfaceVariant: const Color(0xFF3F4A3D),
        ),
        fontFamily: 'Inter',
        cardTheme: const CardThemeData(
          color: Colors.white,
          elevation: 0,
          margin: EdgeInsets.symmetric(vertical: 6, horizontal: 16),
        ),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/riwayat': (context) => const RiwayatScreen(),
        '/wallet': (context) => const WalletScreen(),
      },
      home: const MainNavigation(),
    );
  }
}