import 'package:flutter/material.dart';

class PageTransitionLoaderRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  PageTransitionLoaderRoute({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeInOut),
            );

            return Stack(
              children: [
                FadeTransition(
                  opacity: fadeAnimation,
                  child: child,
                ),
                if (animation.status == AnimationStatus.forward)
                  Positioned.fill(
                    child: Container(
                      color: Colors.black.withValues(alpha: 0.05),
                      child: const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  ),
              ],
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        );
}
