import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:waya_core/core/theme/waya_theme.dart';
// import 'package:waya_core/core/firebase/firebase_config.dart';

void main() async {
  // await FirebaseConfig.init(); // Uncomment after adding google-services.json
  runApp(const ProviderScope(child: WayaClientApp()));
}

class WayaClientApp extends StatelessWidget {
  const WayaClientApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Waya Clientes',
      theme: WayaTheme.light,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Waya - ¡Muévete a lo que sigue!')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Bienvenido a Waya Clientes',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Solicitar Viaje'),
            ),
          ],
        ),
      ),
    );
  }
}
