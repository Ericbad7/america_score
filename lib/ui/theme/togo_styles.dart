import 'package:flutter/material.dart';
import 'dart:ui';

class TogoColors {
  static const Color green = Color(0xFF00C853); 
  static const Color yellow = Color(0xFFFFD600);
  static const Color red = Color(0xFFFF1744);
  static const Color glassBg = Color(0x1AFFFFFF);
  static const Color glassBorder = Color(0x33FFFFFF);
  static const Color surface = Color(0xFF0A0A0A);
}

class TogoStyles {
  static BoxDecoration glassDecoration({Color? glowColor, double opacity = 0.08, double radius = 24}) {
    return BoxDecoration(
      color: Colors.white.withOpacity(opacity),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: glowColor?.withOpacity(0.3) ?? TogoColors.glassBorder),
      boxShadow: [
        if (glowColor != null)
          BoxShadow(
            color: glowColor.withOpacity(0.15),
            blurRadius: 25,
            spreadRadius: -5,
          ),
      ],
    );
  }

  static Widget glassEffect({required Widget child, double blur = 15, double radius = 24}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: child,
      ),
    );
  }

  static const TextStyle titleStyle = TextStyle(
    fontSize: 42,
    fontWeight: FontWeight.w900,
    letterSpacing: -1,
    color: Colors.white,
    height: 1,
  );

  static const TextStyle sectionTitleStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    letterSpacing: 2,
    color: TogoColors.yellow,
  );

  static const TextStyle headerStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w900,
    letterSpacing: 1.5,
    color: Colors.white,
  );

  static InputDecoration inputDecoration(String hint, {Widget? prefixIcon, Widget? suffixIcon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
      filled: true,
      fillColor: Colors.white.withOpacity(0.05),
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: TogoColors.yellow, width: 1),
      ),
    );
  }
}
