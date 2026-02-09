import 'package:flutter/material.dart';

class AppText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final double? fontSize;
  final TextAlign? textAlign;

  const AppText({
    super.key,
    required this.text,
    this.style,
    this.fontSize,
    this.textAlign,
  });

  // Calculate scaled font size based on screen width
  double _getScaledFontSize(BuildContext context, double baseFontSize) {
    double width = MediaQuery.of(context).size.width;
    
    // Define breakpoints
    if (width < 600) {
      return baseFontSize; // Mobile - use base size
    } else if (width < 1200) {
      return baseFontSize * 1.2; // Tablet - 20% larger
    } else {
      return baseFontSize * 1.5; // Desktop - 50% larger
    }
  }

  @override
  Widget build(BuildContext context) {
    double scaledFontSize = _getScaledFontSize(context, fontSize ?? 16.0);
    
    return Text(
      text,
      textAlign: textAlign,
      style: style?.copyWith(fontSize: scaledFontSize) ?? 
             TextStyle(fontSize: scaledFontSize),
    );
  }
}