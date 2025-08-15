import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:promedios_ul/components/nav_bar.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class CursosPsicologia extends StatefulWidget {
  const CursosPsicologia(BuildContext context, {Key? key}) : super(key: key);

  @override
  _CursosPsicologiaState createState() => _CursosPsicologiaState();
}

class _CursosPsicologiaState extends State<CursosPsicologia> {
  final List<String> PrimerCiclo = [
    'GLOBALIZACIÓN Y REALIDAD NACIONAL',
    'LENGUAJE Y COMUNICACIÓN I',
    'METODOLOGÍAS DE INVESTIGACIÓN',
    'DESARROLLO PERSONAL Y SOCIAL',
    'FUNDAMENTOS DE MATEMATICA',
    'ÉTICA CÍVICA',
  ];

  final List<String> SegundoCiclo = [
    'TEMAS DE FILOSOFIA',
    'LITERATURA Y SOCIEDAD',
    'LENGUAJE Y COMUNICACION II',
    'ECONOMIA Y EMPRESA',
    'PROCESOS SOCIALES Y POLITICOS',
    'ARTE Y CULTURA',
  ];

  final List<String> TercerCiclo = [
    'FILOSOFIA DE LA CIENCIA',
    'PROCESOS COGNITIVOS BASICOS',
    'EXPRESION ESCRITA',
    'PSICOBIOLOGIA HUMANA I',
    'PROBLEMATICA NACIONAL',
    'CONDUCTA SOCIAL',
  ];

  final List<String> CuartoCiclo = [
    'HISTORIA Y SISTEMAS PSICOLOGICOS',
    'PROCESOS COGNITIVOS SUPERIORES',
    'DESARROLLO HUMANO I',
    'PSICOLOGIA DE LA PERSONALIDAD',
    'PSICOBIOLOGIA HUMANA II',
    'SEXUALIDAD HUMANA',
  ];

  final List<String> QuintoCiclo = [
    'PSICOLOGIA DE APRENDIZAJE ',
    'DESARROLLO HUMANO II',
    'TECNICAS DE ENTREVISTA Y OBSERVACION',
    'ESTADISTICA APLICADA A LA PSOLOGIA',
    'PSICOLOGIA DE LA SALUD',
    'TECNICAS DE GRUPOS',
  ];

  final List<String> SextoCiclo = [
    'EPISTEMOLOGIA DE LA PSICOLOGIA',
    'EVALUACION PSICOMETRICA DE PROCESOS COGNITIVOS',
    'METODOLOGIA DE LA INVESTIGACION CUANTITATIVA',
    'PSICOPATOLOGIA',
    'COMPORTAMIENTO ORGANIZACIONAL I',
  ];

  final List<String> SeptimoCiclo = [
    'PSICOLOGIA EDUCATIVA',
    'EVALUACION PSICOMETRICA DE LA PERSONALIDAD',
    'METODOLOGIA DE LA INVESTIGACION CUALITATIVA',
    'EVALUACION PROYECTIVA DE LA PERSONALIDAD',
    'COMPORTAMIENTO DE LA PERSONALIDAD',
    'COMPORTAMIENTO ORGANIZACIONAL II',
  ];

  final List<String> OctavoCiclo = [
    'EVALUACION PSICOPEDAGOGICA',
    'DISEÑO Y CONSTRUCCION DE INSTRUMENTOS PSICOLOGICOS',
    'INTRODUCCION A LA PSICOTERAPIA I',
    'PSICOLOGIA COMUNITARIA',
    'PROCESOS DE RECURSOS HUMANOS Y CICLO DE VIDA COLABORADOR',
  ];

  final List<String> NovenoCiclo = [
    'PSICOLOGIA INSTRUCCIONAL',
    'DIAGNOSTICO E INFORME PSICOLOGICO',
    'INTRODUCCION A LA PSOTERAPIA II',
    'ESTRATEGIAS Y PROGRAMAS DE INTERVENCION EN PROBLEMAS PSICOSOCIALES',
    'CAPACITACION Y DESARROLLO DE TALENTO',
  ];

  final List<String> DecimoCiclo = [
    'ETICA PROFECIONAL',
    'ORIENTACION VOCACIONAL Y OCUPACIONAL',
    'PSICOLOGIA DE LA EXEPCIONALIDAD',
    'DISEÑO Y EVALUACION DE PROYECTOS',
    'CONSEJERIA PSICOLOGICA',
    'DIAGNOSTICO DE CULTURA Y CLIMA ORGANIZACIONAL',
  ];

    final List<String> UndecimoCiclo = [
    'INTERNADO I',
    'SEMIANRIO DE INVESTIGACION I',
    'TEMAS ACTUALES DE PSICOLOGIA',
  ];

    final List<String> DuodecimoCiclo = [
    'INTERNADO II',
    'SEMINARIO DE INVESTIGACION II',
    'TEMAS ACTUALES DE PSICOLOGIA II',
  ];

    final List<String> Electivos = [
    'DESARROLLO DE HABILIDADES SOCIALES',
    'INTRODUCCION A LA NEUROCIENCIA',
    'INTRODUCCION A LA PSICOLOGIA FORENCE',
    'PSICOPATOLOGIA Y PSICOFARMOLOGIA APLICADAS',
    'LIDERAZGO',
    'GESTION POR COMPETENCIAS',
    'TEORIA DEL ENTRENAMIENTO Y BASES BIOLOGICAS DEL DEPORTE',
    'PROBLEMAS DE APRENDIZAJE',
    'PROGRAMAS DE PREVENCION DE CONDUCTAS DE RIESGO EN AMBIENTES EDUCATIVOS',
    'RECLUTAMIENTO Y SELECCION DEL TALENTO',
    'APLICACIONES DE LA PSICOLOGÍA DEL DEPORTE EN CONTEXTOS DIVERSOS',
    'MODIFICACIONES DE CONDUCTA EN EL AULA',
    'PSICOLOGIA FORENSE',
    'EVALUACION DE DESEMPEÑO',
    'EVALUACION CLINICA DE NIÑOS Y ADOLESCENTES',
    'DESARROLLO ORGANIZACIONAL',
    'NEUROCIENCIA DEL COMPORTAMIENTO ORGANIZACIONAL IMPLICACIONES Y APLICACIONES',
    'INVESTIGACION E INTERVENCION DESDE NEUROCIENCAS APLICADAS',
    'INTERVENCION PSCOLOGICA FORENSE',
    'INTERVENCION PSICOLOGICA EN EL DEPORTE',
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
            child: CursosPsicologia(context),
          ),
        ],
      )
    );
  }

