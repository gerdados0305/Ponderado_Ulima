import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:promedios_ul/components/nav_bar.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class CursosAdmin extends StatefulWidget {
  const CursosAdmin(BuildContext context, {Key? key}) : super(key: key);

  @override
  _CursosAdminState createState() => _CursosAdminState();
}

class _CursosAdminState extends State<CursosAdmin> {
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
    'INTRODUCCION A LAS FINANZAS',
    'CONTABILIDAD GENERAL',
    'MATEMATICA PARA LA GESTION DE NEGOCIOS',
    'ESTADISTICA PARA LA GESTION EMPRESARIAL I',
    'HERRAMIENTAS INFORMATICAS PARA LA GESTION I',
  ];

  final List<String> CuartoCiclo = [
    'PLANEAMIENTO ESTRATÉGICO I / STRATEGIC PLANNING I',
    'COSTOS Y PRESUPUESTOS',
    'INTRODUCCIÓN AL MARKETING / INTRODUCTION TO MARKETING',
    'ESTADISTICA PARA LA GESTION EMPRESARIAL II',
    'MICROECONOMÍA / MICROECONOMICS',
    'HERRAMIENTAS INFORMÁTICAS PARA LA GESTIÓN II',
  ];

  final List<String> QuintoCiclo = [
    'DISEÑO ORGANIZACIONAL / ORGANIZATIONAL DESIGN',
    'GESTIÓN DE PERSONAS / PEOPLE MANAGEMENT',
    'ELABORACIÓN DE ESTADOS FINANCIEROS O',
    'GESTIÓN LEGAL EMPRESARIAL',
    'MARKETING ESTRATÉGICO / STRATEGIC MARKETING',
    'MACROECONOMÍA / MACROECONOMICS',
  ];

  final List<String> SextoCiclo = [
    'PLANEAMIENTO ESTRATÉGICO II / STRATEGIC PLANNING II',
    'ANÁLISIS DE LA INFORMACIÓN FINANCIERA / FINANCIAL INFORMATION ANALYSIS',
    'COMPORTAMIENTO ORGANIZACIONAL / ORGANIZATIONAL BEHAVIOR',
    'INVESTIGACIÓN Y ANÁLISIS DE MERCADO / MARKET RESEARCH AND ANALYSIS',
    'ADMINISTRACIÓN DE OPERACIONES / OPERATIONS MANAGEMENT',
    'TECNOLOGÍAS DE INFORMACIÓN PARA LA GESTIÓN / I.T. FOR MANAGEMENT',
  ];

  final List<String> SeptimoCiclo = [
    'TALLER DE INNOVACIÓN Y CREATIVIDAD EMPRESARIAL',
    'LOGÍSTICA Y COMERCIO INTERNACIONAL / LOGISTICS AND INTERNATIONAL TRADE',
    'GESTIÓN FINANCIERA / FINANCIAL MANAGEMENT',
    'TALLER DE LIDERAZGO Y HABILIDADES GERENCIALES',
    'LEGISLACIÓN LABORAL',
    'GESTIÓN COMERCIAL / COMMERCIAL MANAGEMENT',
  ];

  final List<String> OctavoCiclo = [
    'TALLER DE EMPRENDIMIENTO Y CREACIÓN DE NEGOCIOS',
    'GESTIÓN DE LA CADENA DE SUMINISTRO / SUPPLY CHAIN MANAGEMENT',
    'MERCADO DE VALORES / STOCK MARKET',
    'ÉTICA Y SOSTENIBILIDAD EMPRESARIAL / ETHICS AND BUSINESS SUSTAINABILITY',
    'TALLER DE INVESTIGACIÓN EMPRESARIAL',
  ];

  final List<String> NovenoCiclo = [
    'INTELIGENCIA DE NEGOCIOS / BUSINESS INTELLIGENCE',
    'GERENCIA DE OPERACIONES / APPLIED OPERATIONS MANAGEMENT',
    'GERENCIA FINANCIERA / APPLIED FINANCIAL MANAGEMENT',
    'SEMINARIO DE INVESTIGACIÓN EN ADMINISTRACIÓN I',
  ];

  final List<String> DecimoCiclo = [
    'DIRECCIÓN ESTRATÉGICA / STRATEGIC MANAGEMENT',
    'GERENCIA DE PERSONAS / HR STRATEGIC MANAGEMENT',
    'SEMINARIO DE INVESTIGACIÓN EN ADMINISTRACIÓN II',
    'GERENCIA DE MARKETING / MARKETING MANAGEMENT',
  ];

  final List<String> Electivos = [
    'GESTION DE EMPRESAS FAMILIARES',
    'SISTEMAS INTEGRADOS DE GESTION',
    'FINANZAS PERSONALES Y NUEVOS NEGOCIOS',
    'GESTION DEL TALENTO GLOBAL',
    'GESTION DE PERSONAS POR COMPETENCIAS',
    'BRANDING ESTRATEGICO',
    'TALLER DE MARKETING DIGITAL',
    'E.R.P PARA LA GESTION EMPRESARIAL',
    'TURISMO SOSTENIBLE',
    'AGILIDAD ORGANIZACIONAL',
    'GERENCIA DE ACTIVOS FINANCIEROS',
    'MARCA PERSONAL Y GESTION DE CARRERA',
    'C.R.M Y FIDELIZACION DEL CLIENTE',
    'GESTION DE STURTUPS',
    'JUEGO DE NEGOCIOS',
    'GERENCIA DE PROYECTOS',
    'GESTION DE INVERCIONES I',
    'HERRAMIENTAS INFORMATICAS PARA LAS FINANZAS',
    'GESTION AMBIENTAL',
    'SEGURIDAD , SALUD OCUPACIONAL Y WELLNEES ORGANIZACIONAL',
    'RESOLUCION DE CONCLICTOS Y NEGOCIACION',
    'TRADE Y RETAIL MARKETING',
    'INTELIGENCIA ARTIFICIAL PARA LA GESTION',
    'GESTION DE SERVICIO',
    'MODELOS DE OPTIMIZACION LOGISTICA',
    'GESTION DE RIESGOS Y SEGUROS',
    'GESTION DE INVERSIONES II',
    'COACHING, MINDFULNESS E INTELIGENCIA EMOCIONAL',
    'GOBIERNO CORPORATIVO Y COMPLIANCE',
    'MARKETING B2B'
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

            _buildMultiSelect("10mo Ciclo", Electivos, seleccionElectivos, (val) {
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
            child: CursosAdmin(context),
          ),
        ],
      )
    );
  }

