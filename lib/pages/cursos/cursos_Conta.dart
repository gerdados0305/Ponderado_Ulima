import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:promedios_ul/components/nav_bar.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class CursosConta extends StatefulWidget {
  const CursosConta(BuildContext context, {Key? key}) : super(key: key);

  @override
  _CursosContaState createState() => _CursosContaState();
}

class _CursosContaState extends State<CursosConta> {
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
    'ESTADISTICA BASICA PARA LOS NEGOCIOS',
    'MATEMATICA APLICADA A LOS NEGOCIOS',
  ];

  final List<String> TercerCiclo = [
    'FUNDAMENTOS DE ADMINISTRACIÓN / MANAGEMENT FUNDAMENTALS',
    'ESTADISTICA PARA LA GESTION EMPRESARIAL I',
    'FUNDAMENTOS DE FINANZAS',
    'CONTABILIDAD GENERAL',
    'HERRAMIENTAS INFORMATICAS PARA LA GESTION I',
  ];

  final List<String> CuartoCiclo = [
    'ESTADISTICA PARA LA GESTION EMPRESARIAL II',
    'PLANEAMIENTO ESTRATEGICO',
    'COSTOS Y PRESUPUESTOS',
    'PRINCIPIOS DE LA CONTABILIDAD FINANCIERA',
    'MICROECONOMÍA / MICROECONOMICS',
    'HERRAMIENTAS INFORMÁTICAS PARA LA GESTIÓN II',
  ];

  final List<String> QuintoCiclo = [
    'DISEÑO ORGANIZACIONAL / ORGANIZATIONAL DESIGN',
    'CONTABILIDAD GERENCIAL',
    'ELABORACIÓN DE ESTADOS FINANCIEROS',
    'GESTIÓN LEGAL EMPRESARIAL',
    'GESTION TRIBUTARIA',
    'MACROECONOMÍA / MACROECONOMICS',
  ];

  final List<String> SextoCiclo = [
    'ANALISIS Y PLANEAMIENTO FINANCIERO / FINANCIAL ANALYSIS AND PLANNING',
    'AUDITORIA INTERNA Y CUMPLIMIENTO',
    'CONTABILIDAD FINANCIERA INTERMEDIA',
    'IMPUESTO A LA RENTA EMPRESARIAL',
    'TECNOLOGIA DE LA INFORMACION PARA LA GESTION / I.T FOR MANAGMENT',
  ];

  final List<String> SeptimoCiclo = [
    'AUDITORIA FINANCIERA I',
    'FINANZAS CORPORATIVAS I',
    'LEGISLACION LABORAL',
    'IMPUESTOS INDIRECTOS',
    'TALLER DE LIDERAZGO Y HABILIDADES GERENCIALES',
  ];

  final List<String> OctavoCiclo = [
    'BANCA DE INVERCION',
    'INTRODUCCION A LA INVESTIGACION CONTABLE',
    'CONTABILIDA FINANCIERA AVANZADA',
    'TALLER DE EMPRENDIMIENTO Y CREACION DE NEGOCIOS',
    'ETICA Y SOSTENIBILIDAD EMPRESARIAL / ETHICS AND BUSINESS SUSTAINABILITY'
  ];

  final List<String> NovenoCiclo = [
    'SEMINARIO DE INVESTIGACION CONTABLE I',
    'FINANZAS CORPORATIVAS II',
    'INTELIGENCIA DE NEGOCIOS / BUSINESS INTELLIGENCE',
    'AUDITORIA FINANCIERA II',
  ];

  final List<String> DecimoCiclo = [
    'SEMINARIO DE INVESTIGACION CONTABLE II',
    'DIRECCION FINANCIERA APLICADA',
    'CONTABILIDAD FINANCIERA DE GRUPOS ECONOMICOS',
  ];

    final List<String> Electivos = [
    'CONTABILIDAD INTERNACIONAL PARA EL SECTOR PUBLICO',
    'GESTION BANCARIA',
    'SEMINARIO DE INFORMACION CONTABLE',
    'GERENCIA DE ACTIVOS FINANCIEROS',
    'TRIBUTACION SECTORIAL',
    'ERP PARA LA GESTION EMPRESARIAL',
    'AUDITORIA FORENSE',
    'JUEGO DE NEGOCIOS',
    'HERRAMIENTAS INFORMATICAS PARA LAS FINANZAS',
    'GESTION DE INVERCION I',
    'TRIBUTACION INTERNACIONAL Y PRECIOS DE TRANSFERENCIA',
    'NORMAS INTERNACIONALES DE INFORMACION FINANCIERA: PERSPECTIVA TRIBUTARIA',
    'MARKETING PERSONAL',
    'SEGURIDAD, SALUD OCUPACIONAL Y BIENESTAR ORGANIZACIONAL',
    'GESTION DE INVERSIONES II',
    'AUDITORIA Y PLANEAMIENTO TRIBUTARIO',
    'ANALITICA DE NEGOCIOS',
    'GESTION DE RIESGOS Y SEGUROS',
    'COACHING , MINDFULNESS E INTELIGENCIA EMOCIONAL',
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
            child: CursosConta(context),
          ),
        ],
      )
    );
  }

