import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ilare_task/features/input/presentation/view/input_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.outlier});

  final int outlier;

  static const String path = '/result';
  static const String name = 'result';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wynik'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.goNamed(InputScreen.name);
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Wartość odstająca:', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 16),
            Text(
              '$outlier',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
