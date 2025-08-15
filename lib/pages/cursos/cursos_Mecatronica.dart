import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:promedios_ul/components/nav_bar.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class CursosMecatronica extends StatefulWidget {
  const CursosMecatronica(BuildContext context, {Key? key}) : super(key: key);

  @override
  _CursosMecatronicaState createState() => _CursosMecatronicaState();
}

class _CursosMecatronicaState extends State<CursosMecatronica> {
  final List<String> PrimerCiclo = [
    'INTRODUCCION A LA INGENIERIA',
    'LENGUAJE Y COMUNICACIÓN I',
    'METODOLOGÍAS DE INVESTIGACIÓN',
    'DESARROLLO PERSONAL Y SOCIAL',
    'MATEMÁTICA BÁSICA',
    'ÉTICA CÍVICA',
  ];

  final List<String> SegundoCiclo = [
    'ECONOMIA Y EMPRESA',
    'LENGUAJE Y COMUNICACION II',
    'PROCESOS SOCIALES Y POLITICOS',
    'TEMAS DE FILOSOFIA',
    'ALGEBRA LINIAL',
    'CALCULO I',
  ];

  final List<String> TercerCiclo = [
    'INTELIGENCIA ARTIFICIAL APLICADA',
    'CALCULO II',
    'CIRCUITOS DIGITALES',
    'FISICA I',
    'SISTEMAS ORGANIZACIONALES / ORGANIZATIONAL SYSTEMS',
    'DIBUJO MECANICO',
  ];

  final List<String> CuartoCiclo = [
    'ECUACIONES DIFERENCIALES',
    'ESTADISTICA Y PROBABILIDAD',
    'CIRCUITOS ELECTRICOS',
    'FISICA II',
    'FUNDAMENTOS DE MAQUINAS Y MECANISMOS',
    'QUIMICA GENERAL',
  ];

  final List<String> QuintoCiclo = [
    'ANALISIS COMPLEJO Y TRANSFORMADAS',
    'COSTOS Y PRESUPUESTOS',
    'PROGRAMACION DE COMPUTADORAS',
    'MECANICA APLICADA',
    'INGENIERIA DE RESISTENCIAS DE MATERIALES',
    'CIRCUITOS ELECTRONICOS',
  ];

  final List<String> SextoCiclo = [
    'ANALISIS DE SEÑALES Y SISTEMAS',
    'TECNOLOGIA DE MATERIALES E INNOVACION',
    'CONTROL DE SISTEMAS DINAMICOS I',
    'INGENIERIA DE FLUIDOS Y CALOR',
    'DESARROLLO DE COMPETENCIAS GERENCIALES',
    'MICROCONTROLADORES',
    'SENSORES DE ACTUADORES INTELIGENTES',
  ];

  final List<String> SeptimoCiclo = [
    'DISEÑO Y MANUFACTURA ASISTIDA POR COMPUTADOR',
    'MAQUINAS ELECTRICAS',
    'APRENDISAJE DE MAQUINAS / MACHINE LEARNING',
    'SISTEMAS EMBEBIDOS E IOT INDUSTRIAL',
    'CONTROL DE SISTEMAS DINAMICOS II',
    'FORMULACION Y EVALUCION DE PROYECTOS',
  ];

  final List<String> OctavoCiclo = [
    'DISEÑO DE SISTEMAS MECATRONICOS',
    'PROYECTO DE INVESTIGACION',
    'CONTROL DE PROCESOS INDUSTRIALES',
    'MANUFACTURA INTEGRADA POR LA COMPUTADORA',
    'PROCESAMIENTO DIGITAL DE IMAGENES',
  ];

  final List<String> NovenoCiclo = [
    'DISEÑO DE PLANTAS INDUSTRIALES',
    'PROYECTO INTEGRADOR DE MACATRONICA I',
    'GESTION DE PROYECTOS',
  ];

  final List<String> DecimoCiclo = [
    'SISTEMAS ROBOTICOS INDUSTRIALES',
    'PROYECTO INTEGRADOR DE MECATRONICA II',
  ];

  final List<String> Electivos = [
    'SISTEMAS NEUMATICOS',
    'BIG DATA',
    'GESTION DE PROYECTOS DE DISEÑO',
    'SEGURIDAD , SALUD OCUPACIONAL Y BIENESTAR ORGANIZACIONAL',
    'REDES Y PROTOCOLOS INDUSTRIALES',
    'CIBERSEGURIDAD',
    'TECNOLOGIA INDUSTRIAL',
    'SISTEMAS AUTONOMOS NO TRIPULADOS',
    'DISEÑO Y FABRICACION DE GRIPPERS',
    'SISTEMA SCADA',
    'VISION ARTIFICIAL PARA LA ROBOTICA',
    'REALIDAD VIRTUAL Y AUMENTADA',
    'DIGITAL TWIN',
    'TRASFORMACION DIGITAL',
    'DISEÑO PROTOTIPADO',
    'TECNOLOGIAS DE PROGRAMACION',
    'DISEÑO DE PROYECTOS SOSTENIBLES',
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
            child: CursosMecatronica(context),
          ),
        ],
      )
    );
  }

