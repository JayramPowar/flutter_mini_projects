import 'package:flutter/material.dart';
import 'package:first_app/GradientContainer.dart';

void main() {
  runApp(MaterialApp(home: Scaffold(
  body: GradientContainer(
    const Color.fromARGB(255, 234, 66, 66),
    const Color.fromARGB(255, 214, 128, 42)
  ))));
}
