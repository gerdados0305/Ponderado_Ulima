import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:promedios_ul/components/nav_bar.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class CursosCivil extends StatefulWidget {
  const CursosCivil(BuildContext context, {Key? key}) : super(key: key);

  @override
  _CursosCivilState createState() => _CursosCivilState();
}

class _CursosCivilState extends State<CursosCivil> {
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
    'ESTADISTICA BASICA PARA LOS NEGOCIOS',
    'MATEMATICA APLICADA A LOS NEGOCIOS',
  ];

  final List<String> TercerCiclo = [
    'CALCULO II',
    'QUIMICA APLICADA',
    'TOPOGRAFIA',
    'INGENIERIA GRAFICA',
    'PROBABILIDAD Y ESTADISTICA APLICADA',
    'FISICA I',
    'INTELIGENCIA ARTIFICIAL APLICADA',
  ];

  final List<String> CuartoCiclo = [
    'ECUACIONES DIFERENCIALES',
    'TECNOLOGIA DEL CONCRETO',
    'FISICA II',
    'MODELAMIENTO DE INFOMACION DE EDIFICACIONES I',
    'TECNOLOGIA DE CONTRUCCION I',
    'GEOLOGIA APLICADA',
  ];

  final List<String> QuintoCiclo = [
    'PROGRAMACION DIGITAL',
    'ESTADISTICA',
    'TECNOLOGIA DE CONSTRUCCION II',
    'MODELAMIENTO DE INFORMACION DE EDIFICACIONES',
    'DINAMICA',
    'MECANICA DE SUELOS I',
  ];

  final List<String> SextoCiclo = [
    'INSTALACIONES EN EDIFICAIONES ',
    'COSTOS Y PRESUPUESTOS',
    'TECNOLOGIAS DE LOS MATERIALES',
    'RESSITENACIA DE MATERIALES',
    'INGENIERIA AMBIENTAL',
    'MECANICA DE SUELOS II',
  ];

  final List<String> SeptimoCiclo = [
    'MECANICA DE FLUIDOS',
    'GESTION DE PROYECTOS DE CONSTRUCCION',
    'METODOS NUMERICOS',
    'ANALISIS ESTRUCTURAL',
    'INGENIERIA DE TRANSPORTE I',
    'ETICA, LIDERAZGO Y RESPONSABILIDAD SOCIAL',
  ];

  final List<String> OctavoCiclo = [
    'HIDRAULICA',
    'GESTIÓN DE PROYECTOS DE OPERACION Y MANTENIMIENTO',
    'SISMORRESISTENTE',
    'GESTION ESTRATEGICA DE CONTACTOS ',
    'TALLER CONCRETO ARMADO I',
  ];

  final List<String> NovenoCiclo = [
    'HIDROLOGIA',
    'SEMINARIO DE INVESTIGACION I',
  ];

  final List<String> DecimoCiclo = [
    'ESTRUCTURAS METALICAS',
    'SEMINARIO DE INVESTIGACION II',
  ];

    final List<String> Electivos = [
    'GESTION DE CALIDAD',
    'DISEÑO Y CONSTRUCCION VIRTUAL',
    'ANALISIS ESTRUCTURAL II',
    'GEOMATICA',
    'GESTION DE SEGURIDAD Y SALUD EN EL TRABAJO',
    'CONCRETO ARMADO II',
    'CONCRETO PREESFORZADO',
    'ABASTECIMIENTO DE AGUA Y SANEAMIENTO',
    'PUENTES',
    'TUNELES',
    'GESTION DE RIESGOS DE DESASTRES',
    'GEOTECNIA EN INFRAESTRUCTURA DE TRANSPORTE',
    'PRODUCTIVIDAD EN OBRAS',
    'INGENIERIA DE LOS RECURSOS HIDRAULICOS',
    'ALBAÑILERIA',
    'GESTION Y DESARROLLO INMOBILIARIO',
    'GESTION DE RIESGOS EN PROYECTOS',
    'INGENIERIA DE TRANSPORTE II',
    'INFRAESTRUCTURAS SOSTENIBLES',
    'PAVIMENTOS',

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
            child: CursosCivil(context),
          ),
        ],
      )
    );
  }

