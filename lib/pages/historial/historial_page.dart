import 'package:flutter/material.dart';
import 'package:promedios_ul/components/nav_bar.dart';

// Modelo simple para un registro del historial
class HistorialRegistro {
  final DateTime fecha;
  final double promedio;
  final List<String> cursos;

  HistorialRegistro({
    required this.fecha,
    required this.promedio,
    required this.cursos,
  });
}

class HistorialPage extends StatefulWidget {
  const HistorialPage({Key? key}) : super(key: key);

  @override
  _HistorialPageState createState() => _HistorialPageState();
}

class _HistorialPageState extends State<HistorialPage> {
  // Ejemplo de datos de historial (simulados)
  final List<HistorialRegistro> historial = [
    HistorialRegistro(
      fecha: DateTime(2025, 8, 1, 15, 30),
      promedio: 15.7,
      cursos: ['Cálculo I', 'Programación', 'Estadística'],
    ),
    HistorialRegistro(
      fecha: DateTime(2025, 7, 15, 10, 0),
      promedio: 16.2,
      cursos: ['Álgebra', 'Física', 'IA'],
    ),
    // agrega más registros aquí si quieres
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      bottomNavigationBar: const NavBar(selectIndex: 1),
      body: Stack(
        children: [
          Positioned(
            top: -80,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.orange,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: -40,
            left: -80,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.orange,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Center(
            child: Container(
              width: MediaQuery.of(context).size.width * 0.9,
              height: MediaQuery.of(context).size.height * 0.75,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    spreadRadius: 2,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(16),
              child: historial.isEmpty
                  ? const Center(
                      child: Text(
                        'No hay promedios guardados aún.',
                        style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
                      ),
                    )
                  : ListView.builder(
                      itemCount: historial.length,
                      itemBuilder: (context, index) {
                        final registro = historial[index];
                        final fechaStr =
                            '${registro.fecha.day.toString().padLeft(2, '0')}/${registro.fecha.month.toString().padLeft(2, '0')}/${registro.fecha.year} ${registro.fecha.hour.toString().padLeft(2, '0')}:${registro.fecha.minute.toString().padLeft(2, '0')}';
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          elevation: 3,
                          child: ListTile(
                            title: Text('Promedio: ${registro.promedio.toStringAsFixed(2)}'),
                            subtitle: Text('Fecha: $fechaStr\nCursos: ${registro.cursos.join(', ')}'),
                            isThreeLine: true,
                            trailing: const Icon(Icons.arrow_forward_ios),
                            onTap: () {
                              // Aquí puedes añadir la navegación para ver detalles
                            },
                          ),
                        );
                      },
                    ),
            ),
          ),
          // Posición de la imagen quitada como pediste
        ],
      ),
    );
  }
}
