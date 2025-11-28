import 'package:flutter/material.dart';

class MyButton extends StatefulWidget {
  final String textcontent;
  final Function() onTap;

  const MyButton({super.key, required this.onTap, required this.textcontent});

  @override
  State<MyButton> createState() => _MyButtonState();
}

class _MyButtonState extends State<MyButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: ElevatedButton(
        onPressed: widget.onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: _isHovered ? Colors.black : Colors.grey,   
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(widget.textcontent,
        
          style: TextStyle(
            color: _isHovered ? Colors.white : Colors.black,  
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}