import 'package:flutter/material.dart';

void main() {
  runApp(const GuitarPracticeApp());
}

/// Composition root.
///
/// Theme, dependency wiring, and navigation arrive in Stage 4 onward. Until
/// then this exists only to prove the workspace builds and runs on device.
class GuitarPracticeApp extends StatelessWidget {
  const GuitarPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Guitar Practice',
      home: Scaffold(
        body: Center(child: Text('Guitar Practice')),
      ),
    );
  }
}
