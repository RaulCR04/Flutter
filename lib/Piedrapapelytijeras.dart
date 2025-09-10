import 'package:flutter/material.dart';
import 'dart:math';

class PiedraPapelTijeraScreen extends StatefulWidget {
  @override
  _PiedraPapelTijeraScreenState createState() => _PiedraPapelTijeraScreenState();
}

class _PiedraPapelTijeraScreenState extends State<PiedraPapelTijeraScreen> {
  final List<String> opciones = ['Piedra', 'Papel', 'Tijera'];
  String? eleccionUsuario;
  String? eleccionApp;
  String resultado = '';
  int marcadorUsuario = 0;
  int marcadorApp = 0;

  void jugar(String opcion) {
    eleccionUsuario = opcion;
    eleccionApp = opciones[Random().nextInt(3)];
    resultado = calcularResultado(eleccionUsuario!, eleccionApp!);

    setState(() {
      if (resultado == '¡Ganaste!') marcadorUsuario++;
      if (resultado == 'Perdiste') marcadorApp++;
    });
  }

  String calcularResultado(String usuario, String app) {
    if (usuario == app) return 'Empate';
    if ((usuario == 'Piedra' && app == 'Tijera') ||
        (usuario == 'Papel' && app == 'Piedra') ||
        (usuario == 'Tijera' && app == 'Papel')) {
      return '¡Ganaste!';
    }
    return 'Perdiste';
  }

  void reiniciarMarcador() {
    setState(() {
      marcadorUsuario = 0;
      marcadorApp = 0;
      resultado = '';
      eleccionUsuario = null;
      eleccionApp = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Juego: Piedra, Papel o Tijera'),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              child: Text('Menú de Prácticas'),
              decoration: BoxDecoration(color: Colors.blue),
            ),
            ListTile(
              title: Text('Juego: Piedra, Papel o Tijera'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('Práctica 1'),
              onTap: () {
                // Navega a la pantalla de Práctica 1
                Navigator.pushNamed(context, '/practica1');
              },
            ),
            ListTile(
              title: Text('Práctica 2'),
              onTap: () {
                // Navega a la pantalla de Práctica 2
                Navigator.pushNamed(context, '/practica2');
              },
            ),
            // Agrega más opciones según tus prácticas
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Elige tu opción:', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: opciones.map((opcion) {
                return ElevatedButton(
                  onPressed: () => jugar(opcion),
                  child: Text(opcion),
                );
              }).toList(),
            ),
            SizedBox(height: 30),
            if (eleccionUsuario != null && eleccionApp != null)
              Column(
                children: [
                  Text('Tu elección: $eleccionUsuario'),
                  Text('Elección de la app: $eleccionApp'),
                  Text('Resultado: $resultado', style: TextStyle(fontSize: 20)),
                ],
              ),
            SizedBox(height: 30),
            Text('Marcador', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('Usuario: $marcadorUsuario  -  Dispositivo: $marcadorApp'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: reiniciarMarcador,
              child: Text('Reiniciar marcador'),
            ),
          ],
        ),
      ),
    );
  }
}