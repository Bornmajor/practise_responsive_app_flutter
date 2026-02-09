import 'package:flutter/material.dart';
import '../utils/device_helper.dart';

class UiConstants {
  // Spacings - now methods instead of constants
  static double spacingSmall(BuildContext context) {
    return DeviceHelper.responsive(
      context,
      mobile: 8.0,
      tablet: 12.0,
      desktop: 16.0,
    );
  }

  static double spacingMedium(BuildContext context) {
    return DeviceHelper.responsive(
      context,
      mobile: 16.0,
      tablet: 24.0,
      desktop: 32.0,
    );
  }

  static double spacingLarge(BuildContext context) {
    return DeviceHelper.responsive(
      context,
      mobile: 24.0,
      tablet: 32.0,
      desktop: 40.0,
    );
  }

  static double spacingXLarge(BuildContext context) {
    return DeviceHelper.responsive(
      context,
      mobile: 32.0,
      tablet: 48.0,
      desktop: 64.0,
    );
  }

  //Paddings
  static EdgeInsetsGeometry paddingSmall(BuildContext context){
    return EdgeInsets.all(
      DeviceHelper.responsive(context, 
      mobile: 8.0,
      tablet: 12.0,
      desktop: 16.0)
    );
  }

  static EdgeInsetsGeometry paddingMedium(BuildContext context){
    return EdgeInsets.all(DeviceHelper.responsive(context, 
    mobile: 16.0,
    tablet: 24.0,
    desktop: 32.0));
  }

  static EdgeInsetsGeometry paddingLarge(BuildContext context){
    return EdgeInsets.all(DeviceHelper.responsive(context, 
    mobile: 24.0,
    tablet: 32.0,
    desktop: 40.0));
  }


}