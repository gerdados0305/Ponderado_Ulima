import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:promedios_ul/components/nav_bar.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class CursosMarketing extends StatefulWidget {
  const CursosMarketing(BuildContext context, {Key? key}) : super(key: key);

  @override
  _CursosMarketingState createState() => _CursosMarketingState();
}

class _CursosMarketingState extends State<CursosMarketing> {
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
    'ESTADISTICA EMPRESARIAL I',
    'CONTABILIDAD GENERAL',
    'ANTROPOLOGIA DEL CONSUMIDOR',
    'INTRODUCCION A LAS FINANZAS',
    'MATEMATICA PARA LA GESTION DE NEGOCIOS',
    'HERRAMIENTAS INFORMATICAS PARA LA GESTION I',
  ];

  final List<String> CuartoCiclo = [
    'COSTOS Y PRESUPUESTOS',
    'SOCIOLOGIA DEL CONSUMIDOR',
    'PROCESOS DE MARKETING',
    'ESTADISTICA EMPRESARIAL II',
    'ADMINISTRACION EMPRESARIAL Y MARKETING',
    'MICROECONOMIA / MICROECONOMICS',
  ];

  final List<String> QuintoCiclo = [
    'ESTADISTICA APLICADA AL MARKETING',
    'CONSUMIDOR Y EXPERIENCIA DEL CLIENTE / COSTUMER EXPERIENCE',
    'ELABORACIÓN DE ESTADOS FINANCIEROS',
    'ADMINISTRACION DE CANALES DE DISTRIBUCION',
    'GESTION DEL PRODUCTO DE MARCA',
    'MACROECONOMÍA / MACROECONOMICS',
  ];

  final List<String> SextoCiclo = [
    'POLITICA DE FIJACION DE PRECIOS',
    'OPERACIONES LOGISTICAS DE MARKETING',
    'INVESTIGACION CUANTITATIVA DE MERCADOS',
    'PUBLICIDAD Y MEDIOS',
    'BRANDING',
    'INVESTIGACION CUALITATIVA DE MERCADOS',
    'CIENCIA DE DATOS APLICADO AL MARKETING',
  ];

  final List<String> SeptimoCiclo = [
    'DIRECCION ESTRATEGICA DE MARKETING',
    'FINANZAS PARA EL MARKETING',
    'MARKETING SOCIAL',
    'COMUNICACION E IMAGEN COPPORATIVA',
    'TRANSFORMACION DIGITAL Y MARKETING',
    'ENDOMARKETING Y GESTION DE PERSONAS',
  ];

  final List<String> OctavoCiclo = [
    'GERENCIA DE VENTAS',
    'ETICA Y SOSTENIBILIDAD EMPRESARIAL / ETHICS AND BUSINESS SUSTAINABILITY',
    'HERRAMIENTAS ESTRATEGICAS DE NEGOCIOS Y MARKETING',
    'METODOS Y TECNICAS DE EVALUACION DE PROYECTOS',
    'E - COMMERCE',
  ];

  final List<String> NovenoCiclo = [
    'TRADE MARKETING Y MERCHANDISING',
    'MARKETING DE SERVICIOS',
    'ANALITICA DE DATOS',
    'SEMINARIO DE INVESTIGACIÓN EN ADMINISTRACIÓN I',
    'NEGOCIACION COMERCIAL',
  ];

  final List<String> DecimoCiclo = [
    'ESTRATEGIAS DE MARKETING INTERNACIONAL',
    'ESTRATEGIA DE RELACIONAMIENTO Y FIDELIZACION',
    'SEMINARIO DE INVESTIGACIÓN EN MARKETING II',
    'PLAN DE MARKETING',
    'PLANEAMIENTO ESTRATEGICO PUBLICITARIO',
  ];

    final List<String> Electivos = [
    'HERRAMIENTAS INFORMATICAS PARA LA GESTION II',
    'PROMOCION Y MARKETING BTL'
    'INTELIGENCIA COMERCIAL',
    'MARKETING RETAILERS',
    'MARKETING DE CENTROS COMERCIALES E HIPERMERCADOS',
    'MARKETING EN LA BASE DE LA PIRAMIDE',
    'NEUROMARKETING',
    'TALLER DE INVESTIGACION DE MERCADOS',
    'DISEÑO DE LA PROPUESTA DE VALOR',
    'MARKETING MOBILE',
    'TALLER DE INBOUND MARKETING',
    'MARKETING Y VENTAS B2B',
    'METODOLOGIAS AGILES EN MARKETING',
    'SIMULACIONES DE DESICIONES DE MARKETING',
    'EMPRENDIMIENTO DE MARKETING 5.0',
    'GERENCIA DE MARKETING DEPORTIVO',
    'PATROCINIO MARCAS DEPORTIVAS Y SPONSORING',
    'METRICAS DE MARKETING',
    'MARKETING PERSONAL',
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
  List<String> seleccionElectivos= [];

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
            const SizedBox(height: 24),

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
            child: CursosMarketing(context),
          ),
        ],
      )
    );
  }

