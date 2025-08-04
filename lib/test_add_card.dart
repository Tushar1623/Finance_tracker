import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/card_service.dart';
import 'screens/cards_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CardService()),
      ],
      child: const MaterialApp(
        home: TestAddCardScreen(),
      ),
    ),
  );
}

class TestAddCardScreen extends StatelessWidget {
  const TestAddCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Test Add Card')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // This should compile without errors
            showDialog(
              context: context,
              builder: (context) => const AddCardDialog(),
            );
          },
          child: const Text('Show Add Card Dialog'),
        ),
      ),
    );
  }
}