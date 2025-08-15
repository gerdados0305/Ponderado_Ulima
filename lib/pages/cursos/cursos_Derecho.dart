import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:promedios_ul/components/nav_bar.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class CursosDerecho extends StatefulWidget {
  const CursosDerecho(BuildContext context, {Key? key}) : super(key: key);

  @override
  _CursosDerechoState createState() => _CursosDerechoState();
}

class _CursosDerechoState extends State<CursosDerecho> {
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
    'EXPRESION ESCRITA ',
    'PROBLEMATICA NACIONAL',
    'HISTORIA NACIONAL DEL DERECHO',
    'INTRODUCCION A LA CIENCIA POLITICA',
    'INTRODUCCION A LAS CIENCIAS JURIDICAS',
    'DERECHO CIVIL I (PRINCIPIOS GENERALES Y PERSONAS NATURALES)',
  ];

  final List<String> CuartoCiclo = [
    'DERECHO CIVIL II (PERSONAS JURIDICAS)',
    'DERECHO CONSTITUCIONAL I (DERECHO CONSTITUCIONAL GENERAL)',
    'LOGICA Y ARGUMENTACION JURIDICA',
    'INTRODUCCION AL DERECHO PROCESAL',
    'DERECHO ROMANO',
    'DERECHO PENAL I (PARTE GENERAL)',
  ];

  final List<String> QuintoCiclo = [
    'DERECHO CIVIL III (ACTO JURIDICO)',
    'DERECHO CONSTITUCIONAL II (DERECHO CONSTITUCIONAL PERUANO)',
    'INTRODUCCION A LA ECONOMIA Y DERECHO',
    'DERECHO PROCESAL CIVIL I',
    'FILOSOFIA DEL DERECHO',
    'DERECHO PENAL II',
  ];

  final List<String> SextoCiclo = [
    'DERECHO CIVIL IV (REALES)',
    'DERECHO PROCESAL CONSTITUCIONAL',
    'INTRODUCCION A LA CONTABILIDAD',
    'DERECHO PROCESAL CIVIL II',
    'DERECHO ADMINISTRATIVO I',
    'DERECHO PROCESAL PENAL I',
  ];

  final List<String> SeptimoCiclo = [
    'DERECHO CIVIL VI (OBLIGACIONES)',
    'DERECHO CIVIL V (FAMILIA)',
    'DERECHO COMERCIAL I (PARTE GENERAL)',
    'DERECHO PROCESAL CIVIL III',
    'DERECHO ADMINISTRATIVO II',
    'DERECHO PROCESAL PENAL II',
  ];

  final List<String> OctavoCiclo = [
    'DERECHO CIVIL VIII (CONTRATOS: PARTE GENERAL)',
    'DERECHO CIVIL III (SUCECIONES)',
    'DERECHO COMERCIAL II (SOCIEDADES I)',
    'DERECHO LABORAL I (PARTE GENERAL)',
    'DERECHO TRIBUTARIO I (CODIGO TRIBUTARIO)',
  ];

  final List<String> NovenoCiclo = [
    'DERECHO CIVIL IX (CON CONTRATOS TIPICOS)',
    'DERECHO PENAL III (PENAL ECONOMICO)',
    'DERECHO COMERCIAL III (SOCIEDADES II)',
    'DERECHO LABORAL II (DERECHO LABORAL INDIVIDUAL)',
    'DERECHO TRIBUTARIO II'
  ];

  final List<String> DecimoCiclo = [
    'DERECHO CIVIL X (GARANTIAS)',
    'SEMINARIO DE INVESTIGACION I',
    'DERECHO COMERCIAL IV (TITULOS VALORES)',
    'ARBITRAJE',
    'DERECHO INTERNACIONAL PUBLICO'
  ];

    final List<String> Undecimo = [
    'DERECHO CIVIL XI (RESPONSABILIDAD CIVIL)',
    'ETICA PROFECIONAL',
    'DERECHO REGISTRAL Y NOTARIAL',
  ];

    final List<String> Duodecimo = [
    'DERECHO INTERNACIONAL PRIVADO',
    'SEMINARIO DE INVESTIGACION II',
    'INTRODUCCION A LAS TECNICAS DE LIGITACION ORAL',
  ];

    final List<String> Electivos = [
    'HISTORIAL DEL DERECHO PERUANO',
    'HISTORIA DE LAS IDEAS POLITICAS',
    'DERECHO PESQUERO',
    'CIENCIA POLITICA',
    'DERECHO AMBIENTAL',
    'CRIMINOLOGIA',
    'DERECHO JUDICIAL',
    'DERECHO MUNICIPAL Y GOBIERNOS LOCALES',
    'TEORIA DEL CONFLICTO Y MARCS',
    'ECONOMIA Y DERECHO',
    'CONTRATACION PUBLICA',
    'DERECHO DEL NIÑO Y DEL ADOLESCENTE',
    'SERVICIOS PUBLICOS Y CONCESIONES DE BIENES PUBLICOS',
    'NEGOCIACION',
    'INGLES JURIDICO I',
    'FUNDAMENTOS DE LA REGULACION',
    'TEMAS DE DERECHO',
    'PROPIEDAD INTELECTUAL',
    'INSTRUMENTOS DE GESTION AMBIENTAL',
    'FINANZAS CORPORATIVAS',
    'ESTADOS FINANCIEROS',
    'TUTELA DEL CONSUMIDOR',
    'DERECHO BANCARIO',
    'DERECHO DE LA COMPETENCIA',
    'DERECHO CONCURSAL',
    'DERECHO URBANISTICO',
    'CALIDAD Y CONTROL REGULATORIO',
    'DERECHO Y TECNOLOGIA I',
    'INTRODUCCION AL DERECHO JURIDICO NORTEAMERICANO',
    'DERECHO DE LA ENERGIA',
    'FUSIONES Y ADQUISICIOES',
    'MERCADO DE VALORES',
    'CONTRATOS MERCANTILES',
    'DERECHO LABORAL III (DERECHO LABORAL COLECTIVO)',
    'SEMINARIO DE DERECHO PROCESAL CIVIL',
    'INGLES JURIDICOS II',
    'DERECHO Y TECNOLOGIA II',
    'COMPLANCE',
    'SEGURIDAD , SALUD OCUPACIONAL Y BIENESTAR ORGANIZACIONAL',
    'TEMAS DE DERECHO II',
    'DERECHO DE LA INTEGRACION',
    'DERECHO DE SEGUROS',
    'DERECHO MINERO',
    'POLITICA INTERNACIONAL',
    'SEMINARIO DE PROPIEDAD',
    'COMERCIO INTERNACIONAL',
    'DERECHO TRIBUTARIO III (IMPOSICION AL CONSUMO)',
    'CONTRATOS BANCARIOS',
    'DERECHO LABORAL IV (DERECHO PROCESAL DEL TRABAJO)',
    'ARBITRAJES ESPECIALES Y DISPUTE BOARDS',
    'PROJECT FINANCE',
    'FONDOS',
    'DERECHO DE LA CONSTRUCCION',
    'REGULACION DE SERVICIOS PUBLICOS',
    'SEMINARIO DE FAMILIA',
    'COOPERACION ECONOMICA INTERNACIONAL',
    'TRIBUTACION INTERNACIONAL',
    'SEMINARIO DE DERECHO CORPORATIVO',
    'TEMAS DE DERECHO III',
    'TEMAS DE DERECHO IV',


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
  List<String> seleccionUndecimoCiclo = [];
  List<String> seleccionDuodecimoCiclo = [];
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
            child: CursosDerecho(context),
          ),
        ],
      )
    );
  }

