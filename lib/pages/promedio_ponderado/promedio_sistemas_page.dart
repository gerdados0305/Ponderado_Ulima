import 'package:flutter/material.dart';

// Mapa fijo de cursos y créditos (ajusta con tus valores)
final Map<String, int> creditosCursos = {
  'INTRODUCCION A LA INGENIERIA': 3,
  'LENGUAJE Y COMUNICACIÓN I': 4,
  'METODOLOGÍAS DE INVESTIGACIÓN': 3,
  'DESARROLLO PERSONAL Y SOCIAL': 2,
  'MATEMÁTICA BÁSICA': 4,
  'ÉTICA CÍVICA': 2,
  'ECONOMIA Y EMPRESA': 3,
  'LENGUAJE Y COMUNICACION II': 4,
  'PROCESOS SOCIALES Y POLITICOS': 2,
  'TEMAS DE FILOSOFIA': 2,
  'ALGEBRA LINIAL': 4,
  'CALCULO I': 4,
  'CALCULO II': 4,
  'SISTEMAS ORGANIZACIONALES / ORGANIZATIONAL SYSTEMS': 3,
  'FISICA PARA SISTEMAS': 3,
  'INTRODUCCION A LA PROGRAMACION': 4,
  'INTELIGENCIA ARTIFICIAL APLICADA': 3,
  'ESTRUCTURAS DISCRETAS DE LA COMPUTACION': 4,
  'CALCULO III': 4,
  'ESTADISTICA Y PROBABILIDAD': 3,
  'MODELACION E INTEGRACION DE SISTEMAS': 3,
  'ARQUITECTURA DE COMPUTADORAS': 4,
  'COSTEO DE OPERACIONES': 3,
  'PROGRAMACION ORIENTADA A OBJETOS': 4,
  'INVESTIGACION DE OPERACIONES I': 3,
  'SISTEMAS OPERATIVOS': 4,
  'ESTADISTICA APLICADA': 3,
  'DESARROLLO DE COMPETENCIAS GERENCIALES': 2,
  'ESTRUCTURA DE DATOS I': 4,
  'MODELAMIENTO DE BASE DE DATOS': 3,
  'INGENIERIA DE PROCESOS DE NEGOCIO': 3,
  'REDES DE COMPUTADORAS': 4,
  'SIMULACION': 3,
  'ESTRUCTURA DE DATOS II': 4,
  'PROGRAMACION WEB': 3,
  'GESTION FINANCIERA': 2,
  'SISTEMAS DE INTELIGENCIA EMPRESARIAL': 4,
  'GESTION DE OPERACIONES': 3,
  'INGENIERIA DE SOFTWARE I': 4,
  'APRENDIZAJE MAQUINA / MACHINE LEARNING': 3,
  'CIBERSEGURIDAD / CIBERSECURITY': 4,
  'PROPUESTA DE INVESTIGACION': 2,
  'SISTEMAS ERP': 3,
  'AUDITORIA Y CONTROL DE SISTEMAS': 3,
  'INGENIERIA DE SOFTWARE II': 4,
  'PLANEAMIENTO ESTRATEGICO': 3,
  'GESTION DE PROYECTOS': 3,
  'SEMINARIO DE INVESTIGACION I': 2,
  'SEGURIDAD DE SISTEMAS': 4,
  'SEMINARIO DE INVESTIGACION II': 2,
  'GESTION DE SERVICIOS DIGITALES': 3,
  'PROYECTO INTEGRADOR DE SISTEMAS': 5,
  'PARADIGMAS DE PROGRAMACION': 3,
  'INTERNET DE LAS COSAS': 3,
  'GESTION DE BASE DE DATOS': 3,
  'ANALISIS Y DISEÑO DE ALGORITMOS': 4,
  'REDES AVANZADAS': 4,
  'INGENIERIA DEL CONOCIMIENTO': 3,
  'DEEP LEARNING': 3,
  'PROGRAMACION MOVIL': 3,
  'TOPICOS AVANZADOS EN CIBERSEGURIDAD': 4,
  'SISTEMAS DISTRIBUIDOS': 3,
  'ANALITICA CON BIG DATA': 3,
  'ANALITICA DE NEGOCIOS': 3,
  'PROYECTO DE DESARROLLO DE SOFTWARE': 5,
  'CONPUTACION EN LA NUBE': 3,
  'INNOVACION DIGITAL': 2,
  'PROYECTO DE VIDEOJUEGOS': 4,
  'ARQUITECTURA EMPRESARIAL': 3,
  'INTERACCION HUMANO COMPUTADORA': 3,
  'ARQUITECTURA DE TECNOLOGIAS DE LA INFORMACION': 3,
  'DEVOPS': 3,
  'ARQUITECTURA DE SOFTWARE': 3,
};

class PromedioPage extends StatefulWidget {
  final List<String> cursosSeleccionados;

  const PromedioPage({Key? key, required this.cursosSeleccionados}) : super(key: key);

  @override
  _PromedioPageState createState() => _PromedioPageState();
}

class _PromedioPageState extends State<PromedioPage> {
  final Map<String, String> notasCursos = {};
  double? promedioPonderado;

  @override
  void initState() {
    super.initState();
    for (var curso in widget.cursosSeleccionados) {
      notasCursos[curso] = '';
    }
  }

  void calcularPromedio() {
    double sumaNotasPorCreditos = 0;
    int sumaCreditos = 0;

    notasCursos.forEach((curso, notaStr) {
      double? nota = double.tryParse(notaStr);
      int creditos = creditosCursos[curso] ?? 0;
      if (nota != null && creditos > 0) {
        sumaNotasPorCreditos += nota * creditos;
        sumaCreditos += creditos;
      }
    });

    setState(() {
      if (sumaCreditos == 0) {
        promedioPonderado = null;
      } else {
        promedioPonderado = sumaNotasPorCreditos / sumaCreditos;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ingresa tus notas'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: widget.cursosSeleccionados.length,
                itemBuilder: (context, index) {
                  final curso = widget.cursosSeleccionados[index];
                  final creditos = creditosCursos[curso] ?? 0;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            '$curso ($creditos créditos)',
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 60,
                          child: TextField(
                            keyboardType:
                                const TextInputType.numberWithOptions(decimal: true),
                            decoration: const InputDecoration(
                              hintText: 'Nota',
                              border: OutlineInputBorder(),
                              contentPadding:
                                  EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                            ),
                            onChanged: (val) {
                              setState(() {
                                notasCursos[curso] = val;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: calcularPromedio,
              child: const Text('Calcular Promedio Ponderado'),
            ),
            const SizedBox(height: 16),
            if (promedioPonderado != null)
              Text(
                'Promedio Ponderado: ${promedioPonderado!.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              )
            else
              const Text(
                'Ingresa al menos una nota válida para calcular el promedio ponderado.',
                style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
              ),
          ],
        ),
      ),
    );
  }
}
