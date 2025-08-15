import 'package:flutter/material.dart';
import 'package:promedios_ul/pages/carrera/carrera_page.dart';
import 'package:promedios_ul/pages/usuario/usuario_page.dart';
import 'package:promedios_ul/pages/historial/historial_page.dart';
import 'package:promedios_ul/pages/promedio_ponderado/promedio_sistemas_page.dart';
import 'package:promedios_ul/pages/promedio_ponderado/promedio_admin_page.dart';
import 'package:promedios_ul/pages/cursos/cursos_Admin.dart';


void main() {
  runApp(const MyApp());
}

// 3. Widget raíz: define la app, el tema y la navegación inicial
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Promedios Ulima',
      debugShowCheckedModeBanner: false, // Oculta la etiqueta "DEBUG"
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        useMaterial3: true, // Usa Material Design 3
      ),
      initialRoute: '/historial', // Cambia esto por tu pantalla inicial
       
      routes: {
         '/usuario': (context) => UsuarioPage(),
         '/carreras': (context) => CarreraPage(),
         '/historial': (context) => HistorialPage(),
         
       },
    );
  }
}