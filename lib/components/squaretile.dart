import 'package:flutter/material.dart';

class Squaretile extends StatelessWidget {
  final String imagepath;
  final VoidCallback? onTap;  // Callback for tap handling

  const Squaretile({super.key, required this.imagepath, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(  // Wrap in Material for InkWell ripple effects
      color: Colors.transparent,  // Transparent to show background
      child: InkWell(  // Changed from GestureDetector to InkWell for better web suitability
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),  // Match container radius for ripple
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white),
            borderRadius: BorderRadius.circular(16),
            color: Colors.grey[200],
          ),
          child: Image.asset(
            imagepath,
            height: 40,
          ),
        ),
      ),
    );
  }
}