import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:promedios_ul/components/nav_bar.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class CursosIndustrial extends StatefulWidget {
  const CursosIndustrial(BuildContext context, {Key? key}) : super(key: key);

  @override
  _CursosIndustrialState createState() => _CursosIndustrialState();
}

class _CursosIndustrialState extends State<CursosIndustrial> {
  final List<String> PrimerCiclo = [
    'GLOBALIZACIÓN Y REALIDAD NACIONAL',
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
    'SISTEMAS ORGANIZACIONALES/ ORGANIZATIONAL SYSTEMS',
    'DISEÑO ASISTIDO POR EL COMPUTADOR',
    'INTELIGENCIA ARTIFICIAL APLICADA',
    'FÍSICA I',
    'QUIMICA GENERAL I',
    'CALCULO II',
  ];

  final List<String> CuartoCiclo = [
    'COSTEO DE OPERACIONES',
    'FUNDAMENTOS DE PROGRAMACIÓN ',
    'FÍSICA II',
    'ESTADÍSTICA Y PROBABILIDAD',
    'MECANICA',
    'CALCULO III',
  ];

  final List<String> QuintoCiclo = [
    'INVESTIGACIÓN DE OPERACIONES I',
    'FUNDAMENTOS DE OPERACIONES Y LOGÍSTICA/OPERATIONS AND LOGISTICS FUNDAMENTALS',
    'INGENIERÍA ECONÓMICA ',
    'ELECTRICIDAD Y ELECTRÓNICA',
    'ECUACIONES DIFERENCIALES',
    'DISEÑO DE EXPERIMENTOS ',
  ];

  final List<String> SextoCiclo = [
    'INVESTIGACIÓN DE OPERACIONES II',
    'ERGONOMÍA Y DISEÑO DEL TRABAJO',
    'INNOVACIÓN EN INGENIERÍA',
    'PLANEAMIENTO Y CONTROL DE OPERACIONES',
    'PROCESOS INDUSTRIALES ',
  ];

  final List<String> SeptimoCiclo = [
    'INGENIERÍA FINANCIERA',
    'DISEÑO DE INSTALACIONES',
    'INTELIGENCIA DE NEGOCIOS ',
    'MODELOS DE SISTEMAS LOGÍSTICOS',
    'CALIDAD/ QUALITY ',
    'PROCESOS DE MANUFACTURA',
  ];

  final List<String> OctavoCiclo = [
    'SIMULACIÓN DE PROCESOS',
    'MODELAMIENTO PREDICTIVO DE DATOS',
    'SISTEMAS INTEGRADOS DE GESTIÓN ',
    'GESTIÓN DE PROYECTOS',
    'ANÁLISIS DE PROBLEMAS DE INGENIERÍA',
    'AUTOMATIZACIÓN INDUSTRIAL',
  ];

  final List<String> NovenoCiclo = [
    'ÉTICA Y GESTIÓN HUMANA',
    'PROYECTO DE INGENIERÍA APLICADA I',
    'INGENIERÍA COMERCIAL/ COMMERCIAL ENGINEERING',
  ];

  final List<String> DecimoCiclo = [
    'PROYECTO DE INGENIERÍA APLICADA II',
    'GERENCIA ESTRATÉGICA/STRATEGIC MANAGEMENT',
  ];

    final List<String> Electivos = [
    'GLOBALIZACIÓN, CAPITALISMO Y CIENCIA EN EL MUNDO CONTEMPORÁNEO',
    'TALLER DE LIDERAZGO',
    'PROGRAMACION PARA LA INGENIERIA',
    'SISTEMAS DE INFORMACIÓN GERENCIAL',
    'SEGURIDAD, SALUD OCUPACIONAL Y BIENESTAR ORGANIZACIONAL',
    'TALLER DE HABILIDADES GERENCIALES',
    'GESTIÓN DE PROYECTOS DE DISEÑO',
    'TECNOLOGÍA INDUSTRIAL',
    'TRANSFORMACIÓN DIGITAL',
    'INTRODUCCIÓN A SISTEMAS DE GESTIÓN DE BASES DE DATOS',
    'ESTRATEGIA DE INTELIGENCIA EMPRESARIAL',
    'SUPPLY CHAIN MANAGEMENT',
    'COMPRAS Y GESTIÓN DEL ABASTECIMIENTO',
    'JUEGO DE NEGOCIOS',
    'FORMULACIÓN Y EVALUACIÓN DE PROYECTOS'
    'METODOLOGÍAS ÁGILES',
    'DIRECCIÓN EN IMPLEMENTACIÓN DE PROYECTOS',
    'GESTIÓN DEL COMERCIO INTERNACIONAL',
    'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO',
    'DISEÑO DE PROYECTOS SOSTENIBLES',
    'TECNOLOGÍAS DE PROGRAMACIÓN',
    'DISEÑO Y PROTOTIPADO',
    'ROBOTIC PROCESS AUTOMATION',
    'MACHINE LEARNING',
    'HERRAMIENTAS INFORMÁTICAS',
    'LEAN SIX SIGMA',
    'PROCESOS LOGÍSTICOS ERP/ ERP PROCESS WORKSHOP',
    'INGENIERÍA DEL TRANSPORTE Y DISTRIBUCIÓN',
    'GESTIÓN DE OPERACIONES DE SERVICIOS',
    'GESTIÓN DE RECURSOS',
    'GESTIÓN DE RIESGOS Y PORTAFOLIOS',
    'GERENCIA B2B',
    'HERRAMIENTAS DE MARKETING DIGITAL',
    'SOSTENIBILIDAD INDUSTRIAL'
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
            SizedBox(height: 24),

            _buildMultiSelect("Electivos", DecimoCiclo, seleccionDecimoCiclo, (val) {
              setState(() {
                seleccionDecimoCiclo = val;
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
            child: CursosIndustrial(context),
          ),
        ],
      )
    );
  }

