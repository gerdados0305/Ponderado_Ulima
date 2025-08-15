import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:promedios_ul/components/nav_bar.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class CursosAmbiental extends StatefulWidget {
  const CursosAmbiental(BuildContext context, {Key? key}) : super(key: key);

  @override
  _CursosAmbientalState createState() => _CursosAmbientalState();
}

class _CursosAmbientalState extends State<CursosAmbiental> {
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
    'INTELIGENCIA ARTIFICIAL APLICADA',
    'SISTEMAS DE INFORMACION GEOGRAFICA',
    'FUNDAMENTOS DE PROGRAMACION',
    'FISICA I',
    'QUIMICA GENERAL',
    'CALCULO II',
  ];

  final List<String> CuartoCiclo = [
    'PRINCIPIOS DE INGENIERIA SOSTENIBLE',
    'ESTADISTICA Y PROBABILIDAD',
    'BIOLOGIA AMBIENTAL',
    'FISICA II',
    'QUIMICA AMBIENTAL',
    'CALCULO III',
  ];

  final List<String> QuintoCiclo = [
    'ESTADISTICA APLICADA',
    'DERECHO Y LEGISLACION AMBIENTAL',
    'CAMBIO CLIMATICO',
    'TERMODINAMICA',
    'CIENCIA DEL SUELO',
    'TECNICAS INSTRUMENTALES DE ANALISIS',
  ];

  final List<String> SextoCiclo = [
    'GESTION SOSTENIVLE DE RESIDUOS',
    'COSTEO DE PROYECTOS AMBIENTALES',
    'TECNICAS DE CONTROL DE CONTAMINACION DEL AIRE',
    'ENERGIAS RENOVABLES',
    'MECANICA DE FLUIDOS',
    'MICROBIOLOGIA AMBIENTAL',
  ];

  final List<String> SeptimoCiclo = [
    'MEDIO AMBIENTE Y SOCIEDAD',
    'RECURSOS NATURALES Y ECOSISTEMAS',
    'TECNICAS DE CONTROL DE LA CONTAMINACION DEL AGUA',
    'ETICA Y RESPONSABILIDAD SOCIAL',
    'SISTEMAS INTEGRADOS DE GESTION',
    'ECONOMIA AMBIENTAL',
  ];

  final List<String> OctavoCiclo = [
    'EVALUACION DEL IMPACTO AMBIENTAL',
    'HIDROLOGIA',
    'TECNICAS DE CONTROL DE LA CONTAMINACION DEL SUELO',
    'INTELIGENCIA DE NEGOCIOS',
    'GESTION DE RECURSOS ENERGETICOS',
  ];

  final List<String> NovenoCiclo = [
    'ECOTOXICOLOGIA AMBIENTAL',
    'PROYECTO DE INTELIGENCIA APLICADA I',
    'FORMULACION Y DISEÑO DE PROYECTOS SOSTENIBLES',
  ];

  final List<String> DecimoCiclo = [
    'PROYECTO DE INGENIERIA APLICADA II',
    'RESTAURACION Y COMPENSACION AMBIENTAL',
    'GESTION DE PROYECTOS',
  ];

  final List<String> Electivos = [
    'SERVICIOS ECOSISTEMICOS',
    'ECOLOGIA',
    'ECONOMIA CIRCULAR',
    'ANALISIS DEL CICLO DE LA VIDA',
    'TECNOLOGIA SOLAR FOTOVOLTAICA',
    'SEGURIDAD , SALUD OCUPACIONAL Y BIENESTAR ORGANIZACIONAL',
    'CALIDAD DEL AIRE ANTERIOR',
    'EVALUACION DE RIESGOS Y GESTION DE PRODUCTOS QUIMICOS PELIGROSOS',
    'DERECHO AMBIENTAL Y SALUD HUMANA',
    'LOGISTICS WITH GREEN & SUSTAINABLE SUPPLY CHAIN',
    'PREVENCION Y NEGOCIACION DE CONFLICTOS AMBIENTALES',
    'GESTION DE RIESGOS AMBIENTALES',
    'ESTRATEGIAS AMBIENTALES PARA LA DESCARBONIZACION',
    'BIOTECNOLOGIA AMBIENTAL',
    'DISEÑO Y PROTOTIPADO',
    'APLICACIONES IoT PARA LA SOSTENIBILIDAD AMBIENTAL',
    'MODELAMIENTO Y SIMULACION DE SISTEMAS AMBIENTALES',
    'TECNOLOGIAS DE BIORREMEDACION',
    'MANEJO DE SITIOS CONTAMINADOS',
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
            child: CursosAmbiental(context),
          ),
        ],
      )
    );
  }

