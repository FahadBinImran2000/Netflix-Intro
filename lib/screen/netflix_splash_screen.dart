import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:netflix_intro/widgets/theme_toggle_button.dart';

class NetflixSplashScreen extends StatefulWidget {
  final bool isDarkTheme;
  final VoidCallback onThemeChange;

  const NetflixSplashScreen({
    super.key,
    required this.isDarkTheme,
    required this.onThemeChange,
  });

  @override
  State<NetflixSplashScreen> createState() => _NetflixSplashScreenState();
}

class _NetflixSplashScreenState extends State<NetflixSplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  void restartAnimation() {
    _controller.reset();
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant NetflixSplashScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isDarkTheme != widget.isDarkTheme) {
      restartAnimation();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          // Animation
          Center(
            child: Lottie.asset(
              'assets/lottie/netflix.json',
              controller: _controller,
              onLoaded: (composition) {
                _controller
                  ..duration = composition.duration
                  ..forward();
              },
              repeat: false,
              fit: BoxFit.contain,
            ),
          ),
          // Theme Toggle Button
          Positioned(
            top: 60,
            right: 20,
            child: ThemeToggleButton(
              isDarkTheme: widget.isDarkTheme,
              onPressed: widget.onThemeChange,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
