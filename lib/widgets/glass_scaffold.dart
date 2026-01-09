import 'dart:ui';
import 'package:flutter/material.dart';

class GlassScaffold extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final bool extendBody;

  const GlassScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.extendBody = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: extendBody,
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: appBar == null
          ? null
          : PreferredSize(
        preferredSize: appBar!.preferredSize,
        child: ClipRRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
            child: Container(
              color: const Color(0xFF5B9FFF).withOpacity(0.45),
              child: appBar,
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          body,

          // ===== TOP GLASS LINE =====
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 6,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF5B9FFF),
                      Color(0xFF4A7FE8),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ===== BOTTOM GLASS LINE =====
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 6,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF5B9FFF),
                      Color(0xFF4A7FE8),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
      bottomNavigationBar: bottomNavigationBar == null
          ? null
          : ClipRRect(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(28),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xFF3D4A7A).withOpacity(0.55),
                  const Color(0xFF2B3566).withOpacity(0.75),
                ],
              ),
            ),
            child: bottomNavigationBar,
          ),
        ),
      ),
    );
  }
}