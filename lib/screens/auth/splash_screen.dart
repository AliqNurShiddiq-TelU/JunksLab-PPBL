import 'dart:async';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _controller.forward();

    // Otomatis navigasi setelah 3 detik
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/login');
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF7FAF5),
              Color(0xFFE8F3E9),
            ],
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Center Logo dan Slogan
            FadeTransition(
              opacity: _opacityAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Brand Logo
                    Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF006B23).withOpacity(0.1),
                            blurRadius: 30,
                            offset: const Offset(0, 10),
                          )
                        ],
                      ),
                      padding: const EdgeInsets.all(24),
                      child: Image.network(
                        'https://lh3.googleusercontent.com/aida/ADBb0uhhdIgHz-f4kf2ffIE5xkJq-NHxb12goPe9GGEDeysUqBnIK5SEMPy8zlgOw5H03vRVmW6SU0skm32BkPKAZFto3MY2z-Ohvt0kVZArUfA-_8VaCYDnyzjdgOHlUbhjg4FxlyCzs4njDOwqoyqQ35vx0IvhvnxGN-VPqtXVjyB6Z7hnjeaxzkUZm9QTL_m1iR-STaqsKQIvwQHlHRstlJzUAZAns4ZG7uTq8w867XFhkaD8y2XNlCkUpxVp',
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'JunksLab',
                      style: TextStyle(
                        fontFamily: 'Hanken Grotesk',
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF006B23),
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Ubah Limbah Makanan Menjadi Nilai',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF3F4A3D),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Loading Indicator di posisi bawah
            Positioned(
              bottom: 80,
              child: Column(
                children: [
                  const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                      valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF006B23)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'LOADING APP...',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                      color: const Color(0xFF006B23).withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}