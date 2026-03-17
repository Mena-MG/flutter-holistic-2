//TextFormField
import 'package:flutter/material.dart';

class Customtext extends StatelessWidget {
  final String text;
  final IconData icon;
  final TextEditingController controller;
  final String? Function(String?)? func;
  // final bool? obscureText;

  const Customtext({
    Key? key,
    required this.text,
    required this.icon,
    required this.controller,
    this.func,
    // this.obscureText = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextFormField(
        // obscureText: obscureText!,
        validator: func,
        controller: controller,
        decoration: InputDecoration(
          suffixIcon: Icon(icon),
          labelText: text,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        ),
      ),
    );
  }
}
