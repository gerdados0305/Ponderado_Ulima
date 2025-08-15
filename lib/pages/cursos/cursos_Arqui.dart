import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:promedios_ul/components/nav_bar.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class CursosArqui extends StatefulWidget {
  const CursosArqui(BuildContext context, {Key? key}) : super(key: key);

  @override
  _CursosArquiState createState() => _CursosArquiState();
}

class _CursosArquiState extends State<CursosArqui> {
  final List<String> PrimerCiclo = [
    'DESARROLLO PERSONAL Y SOCIAL',
    'MATEMATICA PARA ARQUITECTURA',
    'LENGUAJE Y COMUNICACIÓN I',
    'PROYECTO DE ARQUITECTURA I',
    'DIBUJO I',
    'ÉTICA CÍVICA',
  ];

  final List<String> SegundoCiclo = [
    'ECONOMIA Y EMPRESA',
    'LENGUAJE Y COMUNICACION II',
    'PROCESOS SOCIALES Y POLITICOS',
    'TEMAS DE FILOSOFIA',
    'PROYECTO DE ARQUITECTURA II',
    'DIBUJO II',
  ];

  final List<String> TercerCiclo = [
    'PROYECTO DE ARQUITECTURA III',
    'DIBUJO III',
    'HISTORIAL DE ARTE',
    'ESTADISTICA',
    'CONSTRUCCION I',
    'FISICA',
  ];

  final List<String> CuartoCiclo = [
    'PRYECTO DE ARQUITECTURA IV',
    'GRAFICA DIGITAL',
    'HISTORIAL Y TEORIAL DE LA ARQUITECTURA I',
    'MEDIO AMBIENTE Y RECURSOS NATURALES',
    'CONSTRUCCION II',
    'ORIENTACION ESTRUCTURAL',
  ];

  final List<String> QuintoCiclo = [
    'PROYECTO DE ARQUITECTURA V',
    'DIBUJO Y PRESENTACION DE PROYECTOS',
    'HISTORIA Y TEORIA DE LA ARQUITECTURA II',
    'ACONDICIONAMIENTO AMBIENTAL I',
    'INSTALACIONES I',
    'ESTRUCTURAS I',
  ];

  final List<String> SextoCiclo = [
    'PROYECTO DE ARQUITECTURA VI',
    'URBANISMO I',
    'HISTORIA Y TEORIA DE ARQUITECTURA III',
    'ACONDICIONAMIENTO AMBIENTAL II',
    'INTALACIONES II',
    'ESTRUCTURAS II',
  ];

  final List<String> SeptimoCiclo = [
    'PROYECTO DE ARQUITECTURA VII',
    'URBANISMO II',
    'HISTORIAL DE LA ARQUITECTURA PERUANA',
    'GESTION DE PROYECTOS I',
    'METRADOS , PRESUPUESTOS Y PROGRAMACION DE OBRA',
    'ESTRUCTURAS III',
  ];

  final List<String> OctavoCiclo = [
    'PROYECTO DE ARQUITECTURA VIII',
    'DESARROLLO DE PROYECTO',
    'GESTION DE PROYECTOS II',
  ];

  final List<String> NovenoCiclo = [
    'PROYECTO DE ARQUITECTURA IX',
    'GESTION DE PROYECTOS III',
  ];

  final List<String> DecimoCiclo = [
    'PROYECTOS DE FIN DE CARRERA',
    'GESTION DE PROYECTOS IV',
    'SEMINARIO DE INVESTIGACION EN ARQUITECTURA',
  ];

    final List<String> Electivos = [
    'FOTOGRAFIA',
    'APUNTES',
    'CAD AVANZADO',
    'DISEÑO Y FABRICACION DIGITAL',
    'ARQUITECTURA DE INTERIORES',
    'ARQUITECTURA PAISAJISTICA',
    'CONSERVACION DEL PATRIMONIO EDIFICADO',
    'ACABADOS DE CONSTRUCCION',
    'TOPOGRAFIA Y MECANICA DE SUELOS',
    'DISEÑO DE LA VIVIENDA',
    'ANALISIS REGIONAL Y URBANO',
    'ACUSTICA',
    'CONSERVACION DE CENTROS HISTORICOS',
    'DISEÑO LUMINICO ARQUITECTONICO',
    'SEGURIDAD Y SALUD OCUPACIONAL Y BIENESTAR ORGANIZACIONAL',
    'SEMINARIO DE CONTRUCCION',
    'SEMINARIO DE URBANISMO',
  ];

  // Variables para almacenar selección de cada ciclo
  List<String> seleccionPrimerCiclo = [];
  List<String> seleccionSegundoCiclo = [];
  List<String> seleccionTercerCiclo = [];
  List<String> seleccionCuartoCiclo = [];
  List<String> seleccionQuintoCiclo = [];
  List<String> seleccionSextoCiclo = [];
  List<String> seleccionSeptimoCiclo = [];
  List<String> seleccionOctavoCiclo = [];
  List<String> seleccionNovenoCiclo = [];
  List<String> seleccionDecimoCiclo = [];
  List<String> seleccionElectivos = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Selecciona cursos por ciclo")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildMultiSelect("1er Ciclo", PrimerCiclo, seleccionPrimerCiclo, (val) {
              setState(() {
                seleccionPrimerCiclo = val;
              });
            }),
            SizedBox(height: 24),

            _buildMultiSelect("2do Ciclo", SegundoCiclo, seleccionSegundoCiclo, (val) {
              setState(() {
                seleccionSegundoCiclo = val;
              });
            }),
            SizedBox(height: 24),

            _buildMultiSelect("3er Ciclo", TercerCiclo, seleccionTercerCiclo, (val) {
              setState(() {
                seleccionTercerCiclo = val;
              });
            }),
            SizedBox(height: 24),

            _buildMultiSelect("4to Ciclo", CuartoCiclo, seleccionCuartoCiclo, (val) {
              setState(() {
                seleccionCuartoCiclo = val;
              });
            }),
            SizedBox(height: 24),

            _buildMultiSelect("5to Ciclo", QuintoCiclo, seleccionQuintoCiclo, (val) {
              setState(() {
                seleccionQuintoCiclo = val;
              });
            }),
            SizedBox(height: 24),

            _buildMultiSelect("6to Ciclo", SextoCiclo, seleccionSextoCiclo, (val) {
              setState(() {
                seleccionSextoCiclo = val;
              });
            }),
            SizedBox(height: 24),

            _buildMultiSelect("7mo Ciclo", SeptimoCiclo, seleccionSeptimoCiclo, (val) {
              setState(() {
                seleccionSeptimoCiclo = val;
              });
            }),
            SizedBox(height: 24),

            _buildMultiSelect("8vo Ciclo", OctavoCiclo, seleccionOctavoCiclo, (val) {
              setState(() {
                seleccionOctavoCiclo = val;
              });
            }),
            SizedBox(height: 24),

            _buildMultiSelect("9no Ciclo", NovenoCiclo, seleccionNovenoCiclo, (val) {
              setState(() {
                seleccionNovenoCiclo = val;
              });
            }),
            SizedBox(height: 24),

            _buildMultiSelect("10mo Ciclo", DecimoCiclo, seleccionDecimoCiclo, (val) {
              setState(() {
                seleccionDecimoCiclo = val;
              });
            }),
            SizedBox(height: 32),

            _buildMultiSelect("Electivos", Electivos, seleccionElectivos, (val) {
              setState(() {
                seleccionElectivos = val;
              });
            }),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Cursos seleccionados"),
                    content: SingleChildScrollView(
                      child: Text(
                        "1er Ciclo: ${seleccionPrimerCiclo.join(', ')}\n"
                        "2do Ciclo: ${seleccionSegundoCiclo.join(', ')}\n"
                        "3er Ciclo: ${seleccionTercerCiclo.join(', ')}\n"
                        "4to Ciclo: ${seleccionCuartoCiclo.join(', ')}\n"
                        "5to Ciclo: ${seleccionQuintoCiclo.join(', ')}\n"
                        "6to Ciclo: ${seleccionSextoCiclo.join(', ')}\n"
                        "7mo Ciclo: ${seleccionSeptimoCiclo.join(', ')}\n"
                        "8vo Ciclo: ${seleccionOctavoCiclo.join(', ')}\n"
                        "9no Ciclo: ${seleccionNovenoCiclo.join(', ')}\n"
                        "10mo Ciclo: ${seleccionDecimoCiclo.join(', ')}\n"
                        "Electivos: ${seleccionElectivos.join(', ')}",
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Cerrar"),
                      ),
                    ],
                  ),
                );
              },
              child: const Text("Seleccionar"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMultiSelect(String title, List<String> items, List<String> selectedItems, ValueChanged<List<String>> onConfirm) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        MultiSelectDialogField(
          items: items.map((e) => MultiSelectItem<String>(e, e)).toList(),
          initialValue: selectedItems,
          selectedColor: Colors.blueAccent,
          buttonText: Text("Selecciona cursos de $title"),
          title: Text("Cursos $title"),
          onConfirm: onConfirm,
        ),
      ],
    );
  }
}


  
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
            child: CursosArqui(context),
          ),
        ],
      )
    );
  }

