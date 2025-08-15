import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:promedios_ul/components/nav_bar.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class CursosNegocios extends StatefulWidget {
  const CursosNegocios(BuildContext context, {Key? key}) : super(key: key);

  @override
  _CursosNegociosState createState() => _CursosNegociosState();
}

class _CursosNegociosState extends State<CursosNegocios> {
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
    'ESTADISTICA PARA LA GESTION EMPRESARIAL I',
    'CROSS-CULTURAL MANAGEMENT',
    'INTRODUCTION TO INTERNATIONAL BUSINESS',
    'MATEMATICA PARA LA GESTION DE NEGOCIOS',
    'RELACIONES INTENACIONALES / INTERNATIONAL RELATIONS',
    'CONTABILIDAD GENERAL',
  ];

  final List<String> CuartoCiclo = [
    'REGULATION OF INTERNATIONAL BUSINESS TRANSACTIONS',
    'MICROECONOMIA / MICROECONOMICS',
    'ESTADISTICA PARA LA GESTION EMPRESARIAL II',
    'ECONOMIC INTEGRATION PROCESSES',
    'Marketing Internacional, Estudio de Mercado y Estrategias de Ventas / International Marketing, Market Research and Sales Strategies',
    'COSTOS Y PRESUPUESTOS',
  ];

  final List<String> QuintoCiclo = [
    'EXPORTS , IMPORTS AND CUSTOMS',
    'MACROECONOMÍA / MACROECONOMICS',
    'METODOS CUANTITATIVOS PARA LA INVESTIGACION EN NEGOCIOS INTERNACIONALES',
    'INTELIGENCIA EN LOS NEGOCIOS Y BIG DATA',
    'INTELIGENCIA DE MERCADOS INTERNACIONALES',
    'EMPRENDIMIENTO DE NEGOCIOS GLOBALES Y DIGITALES',
  ];

  final List<String> SextoCiclo = [
    'INTERNATIONAL LOGISTICS I',
    'TEORIA DEL COMERCIO INTERNACIONAL',
    'INTERNATIONAL BUSINESS STRATEGIES AND SUSTAINABILITY',
    'DESARROLLO E INNOVACION DE SERVICIO INTERNACIONALES',
    'FINANZAS EMPRESARIALES I',
  ];

  final List<String> SeptimoCiclo = [
    'INTERNATIONAL LOGISTICS II',
    'ESTRATEGIA DE PRODUCCION Y PRECIOS INTERNACIONALES',
    'GLOBAL STANDARTS REQUIREMENTS',
    'ESTRATEGIAS APLICADAS PARA LA NEGOCIACION INTERNACIONAL',
    'INNOVACION AND INTERNATIONAL PRODUCT DEVELOPMENT',
    'FINANZAS EMPRESARIALES II',
  ];

  final List<String> OctavoCiclo = [
    'GLOBAL SUPPLY CHAIN MANAGMENT',
    'ETICA Y SOSTENIBILIDAD EMPRESARIAL',
    'SEMINARIO INTEGRADOR DE NEGOCIOS INTERNACIONALES',
    'COMMERCIAL PROMMOTION, SALES AND INTERNATIONAL COMMUNICATION',
    'DOING GLOBAL BUSINESS AND FOREING DIRECT INVESTMENT',
    'INTERNATIONAL TRADE FINANCE I',
  ];

  final List<String> NovenoCiclo = [
    'GLOBAL HUMAN RESOURSE',
    'STRATEGIC ALLIANCES',
    'SEMINARIO DE INVESTIGACION EN NEGOCIOS INTERNACIONALES I',
    'POLITICA DE COMERCIO EXTERIOR COMPARADA',
    'DESARROLLO DE PROYECTOS SOSTENIBLES INTERNACIONALES',
    'INTERNARIONAL TRADE FINANCE II',
  ];

  final List<String> DecimoCiclo = [
    'DIRECCIÓN ESTRATÉGICA INTERNACIONAL',
    'GLOBAL LOGISTICS MANAGEMENT',
    'INTERNATIONAL CORPORATE FINANCE',
    'SEMINARIO DE INVESTIGACION EN NEGOCIOS INTENACIONALES II',
  ];

  final List<String> Electivos = [
    'INTERNATIONAL BUSINESS WORKSHOP I',
    'INTERNATIONAL BUSINESS WORKSHOP II',
    'DATA ANALYTICS APLICADO A LO NEGOCIOS INTERNACIONALES',
    'TALLER DE INTELIGENCIA DE MERCADOS',
    'COOPERACION INTERNACIONAL PARA EL DESARROLLO SOSTENIBLE',
    'TALLER DE LIDERAZGO Y HABILIDADES GERENCIALES',
    'GLOBAL LEADERSHIP',
    'GESTION DE OPERACIONES GLOBALES I',
    'CIRCULARIDAD EN NEGOCIOS INTENACIONALES',
    'TALLER TEXTIL Y CONFECCIONES',
    'TALLER DE MINERIA , HIDROCARBUROS Y ENERGIA',
    'INNOVACION Y DISEÑO DE PRODUCTOS INTENACIONALES',
    'DIPLOMACIA Y PROTOCOLO',
    'MERCADO DE VALORES',
    'TALLER DE LOGISTICA INTERNACIONAL',
    'OPORTUNIDADES DE IMPORTACION Y EXPORTACION',
    'TALLER DE AGRONEGOCIOS',
    'TALLER DE PESCA Y ACUICULTURA',
    'EVALUACION FINANCIERA DE PROYECTOS DE INVERSION',
    'ADVANCE INTERNATIONAL FINANCE',
    'SEGURIDAD , SALUD OCUPACIONAL Y BIENESTAR ORGANIZACIONAL',
    'INTEGRACION ECONOMICA COMERCIAL ASIA PACIFICO',
    'GESTION DE OPERACIONES GLOBALES II',
    'GESTION DE RIESGOS EN PROYECTOS INTERNACIONALES',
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

            _buildMultiSelect("Electivos", Electivos, seleccionElectivos, (val) {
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
            child: CursosNegocios(context),
          ),
        ],
      )
    );
  }

