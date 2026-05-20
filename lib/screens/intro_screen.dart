import 'dart:async';
import 'package:flutter/material.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> with TickerProviderStateMixin {
  late final AnimationController _logoInController; // fade + appear scale
  late final Animation<double> _logoFade;
  late final Animation<double> _logoAppearScale;

  late final AnimationController _breathController; // breathing pulse
  late final Animation<double> _breathScale;

  bool _showSkip = false;
  Timer? _skipTimer;

  @override
  void initState() {
    super.initState();

    // Logo entrance
    _logoInController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _logoFade = CurvedAnimation(
      parent: _logoInController,
      curve: Curves.easeInOut,
    );

    _logoAppearScale = Tween<double>(begin: 0.96, end: 1.0).animate(
      CurvedAnimation(parent: _logoInController, curve: Curves.easeOut),
    );

    // Breathing effect (after entrance completes)
    _breathController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    _breathScale = Tween<double>(begin: 0.985, end: 1.015).animate(
      CurvedAnimation(parent: _breathController, curve: Curves.easeInOut),
    );

    // Only background first, then logo fade in
    Future.delayed(const Duration(milliseconds: 450), () {
      if (!mounted) return;
      _logoInController.forward().then((_) {
        if (!mounted) return;
        _breathController.repeat(reverse: true);
      });
    });

    // Show SKIP button later (no auto navigation)
    _skipTimer = Timer(const Duration(milliseconds: 1700), () {
      if (!mounted) return;
      setState(() => _showSkip = true);
    });
  }

  @override
  void dispose() {
    _skipTimer?.cancel();
    _logoInController.dispose();
    _breathController.dispose();
    super.dispose();
  }

  void _onSkip() {
    Navigator.pushReplacementNamed(context, '/auth');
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
              Color(0xFFE7F0DB), // soft green
              Color(0xFFF7D6DD), // soft pink
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Center logo
              Center(
                child: FadeTransition(
                  opacity: _logoFade,
                  child: AnimatedBuilder(
                    animation: Listenable.merge([_logoInController, _breathController]),
                    builder: (context, child) {
                      final appear = _logoAppearScale.value;
                      final breath = _logoInController.isCompleted ? _breathScale.value : 1.0;
                      final scale = appear * breath;

                      return Transform.scale(
                        scale: scale,
                        child: child,
                      );
                    },
                    child: Image.asset(
                      'assets/images/logo.png',
                      width: 280,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),

              // Bouncy SKIP button (appears later)
              Positioned(
                right: 28,
                bottom: 34,
                child: AnimatedOpacity(
                  opacity: _showSkip ? 1 : 0,
                  duration: const Duration(milliseconds: 500),
                  child: IgnorePointer(
                    ignoring: !_showSkip,
                    child: _BouncyButton(onTap: _onSkip),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BouncyButton extends StatefulWidget {
  final VoidCallback onTap;

  const _BouncyButton({required this.onTap});

  @override
  State<_BouncyButton> createState() => _BouncyButtonState();
}

class _BouncyButtonState extends State<_BouncyButton> {
  double _scale = 1.0;

  void _onTapDown(TapDownDetails details) {
    setState(() => _scale = 0.94);
  }

  void _onTapUp(TapUpDetails details) {
    setState(() => _scale = 1.0);
    widget.onTap();
  }

  void _onTapCancel() {
    setState(() => _scale = 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFF1E2C8).withOpacity(0.9),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: const Color(0xFF5A6F54).withOpacity(0.4),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Text(
            "SKIP",
            style: TextStyle(
              letterSpacing: 2,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF3F4F3A),
            ),
          ),
        ),
      ),
    );
  }
}