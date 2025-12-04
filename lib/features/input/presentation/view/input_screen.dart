import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ilare_task/core/dependency_injection/dependency_injection.dart';
import 'package:ilare_task/features/outlier_finder/domain/entities/outlier_result.dart';
import 'package:ilare_task/features/outlier_finder/services/outlier_service.dart';
import 'package:ilare_task/features/result/presentation/view/result_screen.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  static const String path = '/input';
  static const String name = 'input';

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final _controller = TextEditingController();
  final _outlierService = inject<OutlierService>();
  String? errorMessage;

  void _onFindOutlier() {
    final result = _outlierService.findOutlierFromInput(_controller.text);
    if (result is OutlierSuccess) {
      context.goNamed(
        ResultScreen.name,
        pathParameters: {'outlier': result.outlier.toString()},
      );
    } else if (result is OutlierFailure) {
      setState(() {
        errorMessage = result.message;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wprowadź liczby')),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Wprowadź liczby',
                errorText: errorMessage,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _onFindOutlier,
                child: const Text('Wyszukaj'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
