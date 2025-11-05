import 'package:flutter/material.dart';
import 'package:nevga_ej20/pantalla_b.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Navegacion entre pantallas',
        home: PantallaA());
  }
}

class PantallaA extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pantalla A')),
      body: Center(
        child: ElevatedButton(
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => PantallaB()));
            },
            child: Text('Ir a pantalla b')),
      ),
    );
  }
}
