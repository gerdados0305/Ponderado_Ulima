import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:promedios_ul/components/nav_bar.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';
import 'package:promedios_ul/pages/cursos/cursos_Civil.dart';

class CursosComunica extends StatefulWidget {
  const CursosComunica(BuildContext context, {Key? key}) : super(key: key);

  @override
  _CursosComunicaState createState() => _CursosComunicaState();
}

class _CursosComunicaState extends State<CursosComunica> {
  final List<String> PrimerCiclo = [
    'GLOBALIZACIÓN Y REALIDAD NACIONAL',
    'LENGUAJE Y COMUNICACIÓN I',
    'METODOLOGÍAS DE INVESTIGACIÓN',
    'DESARROLLO PERSONAL Y SOCIAL',
    'FUNDAMENTOS DE MATEMATICA',
    'ÉTICA CÍVICA',
  ];

  final List<String> SegundoCiclo = [
    'ECONOMIA Y EMPRESA',
    'LENGUAJE Y COMUNICACION II',
    'PROCESOS SOCIALES Y POLITICOS',
    'TEMAS DE FILOSOFIA',
    'LITERATURA Y SOCIEDAD',
    'ARTE Y CULTURA',
  ];

  final List<String> TercerCiclo = [
    'STORYTELLING',
    'GAMIFICACION',
    'FUNDAMENTOS DE LA COMUNICACION',
    'ESTETICAS CONTEMPORANEAS',
    'LENGUAJE GRAFICO',
    'FUNDAMENTOS DE PUBLICIDAD Y MARKETING',
  ];

  final List<String> CuartoCiclo = [
    'BASES DE LA INFORMACION',
    'COMUNICACION Y DESARROLLO',
    'TECNICAS FOTOGRAFICAS',
    'COMUNICACION Y EMPRESA',
    'TECNICAS AUDIOVISUALES',
  ];

  final List<String> QuintoCiclo = [
    'SOCIEDAD Y COMUNICACION',
    'NARRATIVA AUDIOVISUAL',
    'TECNICAS DE AUDIO',
    'TECNICAS DE DISEÑO',
  ];

  final List<String> SextoCiclo = [
    'TECNICAS DE INVESTIGACION',
    'TALLER DE VIDEO',
    'COMUNICACION Y EXPERIENCIA DE USUARIO',
  ];

  final List<String> SeptimoCiclo = [
    'PROCESOS INTERCULTURALES',
    'COMUNICACION Y POLITICA',
    'EDUCACION Y COMUNICACION',
    'SEMIOTICA NARRATIVA',
  ];

  final List<String> OctavoCiclo = [
    'GESTION EMPRESARIAL',
    'TRABAJO DE INVESTIGACION I',
    'TRABAJO PROFECIONAL I'
  ];

  final List<String> NovenoCiclo = [
    'LEGISLACION Y ETICA PROFECIONAL',

  ];

  final List<String> DecimoCiclo = [
    'LEGISLACION Y ETICA PROFECIONAL',
    'TRABAJO DE INVESTIGACION II',
    'TRABAJO PROFECIONAL II',
  ];

    final List<String> Electivos = [
    'COMPORTAMIENTO DEL CONSUMIDOR',
    'PRODUCCION INFORMATIVA',
    'MARCA PERSONAL Y LIDERAZGO',
    'TALLER DE ACTUACION',
    'MUSICALIZACION',
    'ESTRATEGIAS DE MARKETING',
    'POSPRODUCCION AUDIOVISUAL',
    'PUBLICIDAD Y PROMOCION',
    'MEDIOS Y OPINION PUBLICA',
    'IDENTIDAD Y CULTURA CORPORATIVA',
    'DIAGNOSTICO DE LA COMUNICACION',
    'MEDIOS Y DESARROLLO',
    'PERIODISMO TRASMEDIA',
    'TECNICAS DE ANIMACION',
    'DIRECCION DE ARTES VISUALES',
    'TALLER DE FOTOGRAFIA',
    'DISEÑO Y PRODUCCION DE ARTE',
    'HISTORIA Y ESTETICA DEL CINE',
    'CREATIVIDAD PUBLICITARIA',
    'ESTRATEGIA DE MEDIOS',
    'CRONICAS Y ENTREVISTAS',
    'PLANEAMIENTO ESTRATEGICO DE LA COMUNICACION',
    'SOSTENIBILIDAD Y RESPONSABILIDAD SOCIAL',
    'TECNICAS PARA REPORTAJES',
    'GESTION DE CONTENIDOS AUDIOVISUALES',
    'GESTION DE PROYECTO DE VIDEOJUEGOS',
    'DISEÑO SONORO',
    'MOTION GRAPHICS',
    'DISEÑO VISUAL',
    'COLORIZACION Y EFECTOS EN POSPRODUCCION',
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

            _buildMultiSelect("Electivos:", DecimoCiclo, seleccionDecimoCiclo, (val) {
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
            child: CursosComunica(context),
          ),
        ],
      )
    );
  }

