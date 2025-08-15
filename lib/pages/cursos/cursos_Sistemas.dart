import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';
import 'package:promedios_ul/pages/promedio_ponderado/promedio_sistemas_page.dart';

class CursosSistemas extends StatefulWidget {
  const CursosSistemas(BuildContext context, {Key? key}) : super(key: key);

  @override
  _CursosSistemasState createState() => _CursosSistemasState();
}

class _CursosSistemasState extends State<CursosSistemas> {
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
    'ALGEBRA LINIAL',
    'CALCULO I',
  ];

  final List<String> TercerCiclo = [
    'CALCULO II',
    'SISTEMAS ORGANIZACIONALES / ORGANIZATIONAL SYSTEMS',
    'FISICA PARA SISTEMAS',
    'INTRODUCCION A LA PROGRAMACION',
    'INTELIGENCIA ARTIFICIAL APLICADA',
    'ESTRUCTURAS DISCRETAS DE LA COMPUTACION',
  ];

  final List<String> CuartoCiclo = [
    'CALCULO III',
    'ESTADISTICA Y PROBABILIDAD',
    'MODELACION E INTEGRACION DE SISTEMAS',
    'ARQUITECTURA DE COMPUTADORAS',
    'COSTEO DE OPERACIONES',
    'PROGRAMACION ORIENTADA A OBJETOS',
  ];

  final List<String> QuintoCiclo = [
    'INVESTIGACION DE OPERACIONES I',
    'SISTEMAS OPERATIVOS',
    'ESTADISTICA APLICADA',
    'DESARROLLO DE COMPETENCIAS GERENCIALES',
    'ESTRUCTURA DE DATOS I',
    'MODELAMIENTO DE BASE DE DATOS',
  ];

  final List<String> SextoCiclo = [
    'INGENIERIA DE PROCESOS DE NEGOCIO',
    'REDES DE COMPUTADORAS',
    'SIMULACION',
    'ESTRUCTURA DE DATOS II',
    'PROGRAMACION WEB',
    'GESTION FINANCIERA',
  ];

  final List<String> SeptimoCiclo = [
    'SISTEMAS DE INTELIGENCIA EMPRESARIAL',
    'GESTION DE OPERACIONES',
    'INGENIERIA DE SOFTWARE I',
    'APRENDIZAJE MAQUINA / MACHINE LEARNING',
    'CIBERSEGURIDAD / CIBERSECURITY',
  ];

  final List<String> OctavoCiclo = [
    'PROPUESTA DE INVESTIGACION',
    'SISTEMAS ERP',
    'AUDITORIA Y CONTROL DE SISTEMAS',
    'INGENIERIA DE SOFTWARE II',
  ];

  final List<String> NovenoCiclo = [
    'PLANEAMIENTO ESTRATEGICO',
    'GESTION DE PROYECTOS',
    'SEMINARIO DE INVESTIGACION I',
    'SEGURIDAD DE SISTEMAS',
  ];

  final List<String> DecimoCiclo = [
    'SEMINARIO DE INVESTIGACION II',
    'GESTION DE SERVICIOS DIGITALES',
    'PROYECTO INTEGRADOR DE SISTEMAS',
  ];

  final List<String> Electivos = [
    'PARADIGMAS DE PROGRAMACION',
    'INTERNET DE LAS COSAS',
    'GESTION DE BASE DE DATOS',
    'ANALISIS Y DISEÑO DE ALGORITMOS',
    'REDES AVANZADAS',
    'INGENIERIA DEL CONOCIMIENTO',
    'DEEP LEARNING',
    'PROGRAMACION MOVIL',
    'TOPICOS AVANZADOS EN CIBERSEGURIDAD',
    'SISTEMAS DISTRIBUIDOS',
    'ANALITICA CON BIG DATA',
    'ANALITICA DE NEGOCIOS',
    'PROYECTO DE DESARROLLO DE SOFTWARE',
    'CONPUTACION EN LA NUBE',
    'INNOVACION DIGITAL',
    'PROYECTO DE VIDEOJUEGOS',
    'ARQUITECTURA EMPRESARIAL',
    'INTERACCION HUMANO COMPUTADORA',
    'ARQUITECTURA DE TECNOLOGIAS DE LA INFORMACION',
    'DEVOPS',
    'ARQUITECTURA DE SOFTWARE',
  ];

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
              const SizedBox(height: 24),
              _buildMultiSelect("2do Ciclo", SegundoCiclo, seleccionSegundoCiclo, (val) {
                setState(() {
                  seleccionSegundoCiclo = val;
                });
              }),
              const SizedBox(height: 24),
              _buildMultiSelect("3er Ciclo", TercerCiclo, seleccionTercerCiclo, (val) {
                setState(() {
                  seleccionTercerCiclo = val;
                });
              }),
              const SizedBox(height: 24),
              _buildMultiSelect("4to Ciclo", CuartoCiclo, seleccionCuartoCiclo, (val) {
                setState(() {
                  seleccionCuartoCiclo = val;
                });
              }),
              const SizedBox(height: 24),
              _buildMultiSelect("5to Ciclo", QuintoCiclo, seleccionQuintoCiclo, (val) {
                setState(() {
                  seleccionQuintoCiclo = val;
                });
              }),
              const SizedBox(height: 24),
              _buildMultiSelect("6to Ciclo", SextoCiclo, seleccionSextoCiclo, (val) {
                setState(() {
                  seleccionSextoCiclo = val;
                });
              }),
              const SizedBox(height: 24),
              _buildMultiSelect("7mo Ciclo", SeptimoCiclo, seleccionSeptimoCiclo, (val) {
                setState(() {
                  seleccionSeptimoCiclo = val;
                });
              }),
              const SizedBox(height: 24),
              _buildMultiSelect("8vo Ciclo", OctavoCiclo, seleccionOctavoCiclo, (val) {
                setState(() {
                  seleccionOctavoCiclo = val;
                });
              }),
              const SizedBox(height: 24),
              _buildMultiSelect("9no Ciclo", NovenoCiclo, seleccionNovenoCiclo, (val) {
                setState(() {
                  seleccionNovenoCiclo = val;
                });
              }),
              const SizedBox(height: 24),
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
                  List<String> todosCursosSeleccionados = [
                    ...seleccionPrimerCiclo,
                    ...seleccionSegundoCiclo,
                    ...seleccionTercerCiclo,
                    ...seleccionCuartoCiclo,
                    ...seleccionQuintoCiclo,
                    ...seleccionSextoCiclo,
                    ...seleccionSeptimoCiclo,
                    ...seleccionOctavoCiclo,
                    ...seleccionNovenoCiclo,
                    ...seleccionDecimoCiclo,
                    ...seleccionElectivos,
                  ];

                  if (todosCursosSeleccionados.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text('Por favor selecciona al menos un curso.')));
                    return;
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          PromedioPage(cursosSeleccionados: todosCursosSeleccionados),
                    ),
                  );
                },
                child: const Text("Seleccionar"),
              ),
            ],
          ),
        ));
  }

  Widget _buildMultiSelect(String title, List<String> items, List<String> selectedItems,
      ValueChanged<List<String>> onConfirm) {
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
