import 'package:flutter/material.dart';

import 'Colors.dart';

class CommonButton extends StatelessWidget {
  final dynamic child;
  final onTap;
  const CommonButton({super.key, required this.child, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        onPressed: onTap,
        child: child,
      ),
    );
  }
}
