import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:promedios_ul/components/nav_bar.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class CursosEconomia extends StatefulWidget {
  const CursosEconomia(BuildContext context, {Key? key}) : super(key: key);

  @override
  _CursosEconomiaState createState() => _CursosEconomiaState();
}

class _CursosEconomiaState extends State<CursosEconomia> {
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
    'CONTABILIDAD PARA ECONOMISTAS',
    'METODOS MATEMATICOS I',
    'ESTADISTICA GENERAL',
    'HISTORIA DEL PENSAMIENTO ECONOMICO',
    'HERRAMIENTAS INFORMATICAS PARA ECONOMISTAS',
    'INTRODUCCION A LA MICROECONOMIA',
  ];

  final List<String> CuartoCiclo = [
    'TEORIA MICROECONOMICA I',
    'ESTADISTICA APLICADA I',
    'TEORIA MACROECONOMICA I',
    'METODOS MATEMATICOS II',
    'CIENCIA DE DATOS',
    'HISTORIA DE LA ECONOMIA PERUANA',
  ];

  final List<String> QuintoCiclo = [
    'TEORIA MICROECONOMICA II',
    'ESTADISTICA APLICADA II',
    'TEORIA MACROECONOMICA II',
    'METODOS MATEMATICOS III',
    'MATEMATICAS FINANCIERAS Y ACTUARIALES',
  ];

  final List<String> SextoCiclo = [
    'ANALISIS FINANCIERO',
    'ECONOMIA INTERNACIONAL',
    'TEORIA MACROECONOMICA III',
    'METODOS MATEMATICOS IV',
    'TEORIA DE JUEGOS',
    'ECONOMETRIA I',
  ];

  final List<String> SeptimoCiclo = [
    'ECONOMIA FINANCIERA I',
    'ORGANIZACION INDUSTRIAL',
    'TEORIA POLITICA Y MONETARIA',
    'ECONOMIA PERUANA SECTORIAL',
    'TEORIA BANCARIA',
    'ECONOMETRIA II',
  ];

  final List<String> OctavoCiclo = [
    'EVALUACION ECONOMICA DE POLITICAS',
    'ECONOMIA DE LA ELECCION PUBLICA',
    'CRECIMIENTO Y DESARROLLO ECONOMICO',
    'MERCADO DE CAPITALES',
    'TOPICOS AVANZADOS EN ECONOMIA Y FINANZAS',
    'ECONOMIA FINANCIERA II',
  ];

  final List<String> NovenoCiclo = [
    'SEMINARIO DE INVESTIGACION I',
    'POLITICA ECONOMICA',
    'ECONOMIA FINANCIERA APLICADA',
    'ETICA PARA ECONOMISTAS',
    'EVALUACION PRIVADA DE PROYECTOS'
  ];

  final List<String> DecimoCiclo = [
    'SEMINARIO DE INVESTIGACION II',
    'TOPICOS EN INVESTIGACION ECONOMICA',
  ];

  final List<String> Electivos = [
    'ECONOMIA DEL COMPORTAMIENTO Y EXPERIMENTAL',
    'METODOS NO PARAMETRICOS',
    'ECONOMIA AMBIENTAL Y DE LOS RECURSOS NATURALES',
    'REGULACION',
    'GESTION DEL RIESGO',
    'ECONOMIA Y FINANZAS PARA PROGRAMAS DE EXTENCION',
    'ECONOMETRIA APLICADA A LAS FINANZAS',
    'HERRAMIENTAS INFORMATICAS PARA LAS FINANZAS',
    'GESTION DE INVERSIONES I',
    'TEORIA DE JUEGOS COOPERATIVOS',
    'CIENCIA DE DATOS APLICADA',
    'GESTION DE INVERSIONES II',
    'BANCA DE INVERSIONES',
    'INSTRUMENTOS FINANCIEROS',
    'TOPICOS ESPECIALES EN ECONOMIA SOCIAL Y PUBLICA',
    'EVALUACION SOCIAL Y PUBLICA DE PROYECTOS',
    'ETICA PARA LAS FINANZAS',
    'SEGURIDAD, SALUD OCUPACIONAL Y BIENESTAR ORGANIZACIONAL'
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
            child: CursosEconomia(context),
          ),
        ],
      )
    );
  }

