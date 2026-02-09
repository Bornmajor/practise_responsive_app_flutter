import 'package:flutter/material.dart';

class DeviceHelper {
  // Breakpoint constants
  static const double mobileMaxWidth = 600;
  static const double tabletMaxWidth = 1200;

  // Get screen width
  static double getScreenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  // Get screen height
  static double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  // Check if device is mobile/phone
  static bool isMobile(BuildContext context) {
    return getScreenWidth(context) < mobileMaxWidth;
  }

  // Check if device is tablet
  static bool isTablet(BuildContext context) {
    double width = getScreenWidth(context);
    return width >= mobileMaxWidth && width < tabletMaxWidth;
  }

  // Check if device is desktop
  static bool isDesktop(BuildContext context) {
    return getScreenWidth(context) >= tabletMaxWidth;
  }

  // Get device type as enum
  static DeviceType getDeviceType(BuildContext context) {
    double width = getScreenWidth(context);
    if (width < mobileMaxWidth) return DeviceType.mobile;
    if (width < tabletMaxWidth) return DeviceType.tablet;
    return DeviceType.desktop;
  }

  // Get responsive value based on device type
  static T responsive<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop(context)) return desktop ?? tablet ?? mobile;
    if (isTablet(context)) return tablet ?? mobile;
    return mobile;
  }
}

// Enum for device types
enum DeviceType {
  mobile,
  tablet,
  desktop,
}