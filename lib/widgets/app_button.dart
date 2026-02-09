import 'package:flutter/material.dart';
import '../utils/device_helper.dart';

class AppButton extends StatelessWidget {
  final String textBtn;
  final VoidCallback onPressed;

  const AppButton({super.key, required this.textBtn, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(
          horizontal: DeviceHelper.responsive(
            context,
            mobile: 24.0,
            tablet: 32.0,
            desktop: 40.0,
          ),
          vertical: DeviceHelper.responsive(
            context,
            mobile: 12.0,
            tablet: 16.0,
            desktop: 20.0,
          ),
        ),
        minimumSize: Size(
          DeviceHelper.responsive(
            context,
            mobile: 120.0,
            tablet: 150.0,
            desktop: 180.0,
          ),
          DeviceHelper.responsive(
            context,
            mobile: 48.0,
            tablet: 56.0,
            desktop: 64.0,
          ),
        ),
      ),
      child: Text(
        textBtn,
        style: TextStyle(
          fontSize: DeviceHelper.responsive(
            context,
            mobile: 14.0,
            tablet: 16.0,
            desktop: 18.0,
          ),
        ),
      ),
    );
  }
}