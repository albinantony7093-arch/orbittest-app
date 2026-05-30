import 'package:flutter/material.dart';

class TranspBtn extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const TranspBtn({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xff0D3B36), width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            color: Color(0xff0D3B36),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
