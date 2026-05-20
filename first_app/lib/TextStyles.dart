import 'package:flutter/material.dart';

class TextStyles extends StatelessWidget {
  const TextStyles({super.key});
  @override
  Widget build(context) {
    return Text(
      // Add const
      'Hello World',
      style: TextStyle(color: Colors.black, fontSize: 24), // Add const
    );
  }
}
