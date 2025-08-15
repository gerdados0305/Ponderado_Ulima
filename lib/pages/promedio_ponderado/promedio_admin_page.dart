import 'package:flutter/material.dart';

// Mapa fijo de cursos y créditos (ajusta con tus valores)
final Map<String, int> creditosCursosAdmin = {
  // Primer ciclo
  'INTRODUCCION A LA ADMINISTRACION': 3,
  'LENGUAJE Y COMUNICACIÓN I': 4,
  'MATEMÁTICAS BÁSICAS': 4,
  'DESARROLLO PERSONAL Y SOCIAL': 2,
  'METODOLOGÍA DE LA INVESTIGACIÓN': 3,
  'ÉTICA CÍVICA': 2,

  // Segundo ciclo
  'ECONOMÍA GENERAL': 3,
  'LENGUAJE Y COMUNICACIÓN II': 4,
  'MATEMÁTICAS FINANCIERAS': 4,
  'ESTADÍSTICA': 3,
  'TEMAS SOCIALES Y POLÍTICOS': 2,
  'TEMAS DE FILOSOFÍA': 2,

  // Tercer ciclo
  'CONTABILIDAD FINANCIERA I': 4,
  'ESTADÍSTICA APLICADA A LA ADMINISTRACIÓN': 3,
  'MICROECONOMÍA': 3,
  'INFORMÁTICA APLICADA': 3,
  'ÁLGEBRA LINEAL': 4,
  'TEORÍA ADMINISTRATIVA': 3,

  // Cuarto ciclo
  'CONTABILIDAD DE COSTOS': 4,
  'MACROECONOMÍA': 3,
  'ECONOMETRÍA BÁSICA': 3,
  'DERECHO EMPRESARIAL': 3,
  'GESTIÓN DE RECURSOS HUMANOS': 3,
  'ADMINISTRACIÓN DE OPERACIONES': 4,

  // Quinto ciclo
  'CONTABILIDAD GERENCIAL': 4,
  'FINANZAS I': 4,
  'INVESTIGACIÓN DE MERCADOS': 3,
  'MARKETING I': 3,
  'SISTEMAS DE INFORMACIÓN GERENCIAL': 3,
  'ESTRATEGIA COMPETITIVA': 3,

  // Sexto ciclo
  'FINANZAS II': 4,
  'MARKETING II': 3,
  'COMPORTAMIENTO ORGANIZACIONAL': 3,
  'DIRECCION ESTRATÉGICA': 4,
  'GERENCIA DE PRODUCTOS': 3,
  'LOGÍSTICA Y CADENA DE SUMINISTRO': 3,

  // Séptimo ciclo
  'EMPRENDIMIENTO Y PLAN DE NEGOCIOS': 3,
  'GESTIÓN DE CALIDAD': 3,
  'ANÁLISIS FINANCIERO': 4,
  'NEGOCIACIÓN Y CONFLICTOS': 2,
  'GESTIÓN DE PROYECTOS': 3,

  // Octavo ciclo
  'ÉTICA EMPRESARIAL Y RESPONSABILIDAD SOCIAL': 2,
  'MARKETING DIGITAL': 3,
  'AUDITORÍA FINANCIERA': 3,
  'SISTEMAS DE CONTROL Y GOBIERNO CORPORATIVO': 3,
  'GESTIÓN DE TALENTO HUMANO': 3,

  // Noveno ciclo
  'PLANIFICACIÓN Y CONTROL FINANCIERO': 3,
  'COMPORTAMIENTO DE CONSUMIDORES': 3,
  'DERECHO LABORAL': 3,
  'SEMINARIO DE INVESTIGACIÓN I': 2,
  'GESTIÓN DE SERVICIOS': 3,

  // Décimo ciclo
  'SEMINARIO DE INVESTIGACIÓN II': 2,
  'PROYECTO DE GRADO': 6,
  'ÉTICA Y VALORES EN LA ADMINISTRACIÓN': 2,
  'ANÁLISIS DE DATOS Y TOMA DE DECISIONES': 3,

  // Cursos electivos comunes en administración
  'COMERCIO INTERNACIONAL': 3,
  'MARKETING INTERNACIONAL': 3,
  'SISTEMAS DE COSTOS AVANZADOS': 3,
  'GESTIÓN DE LA INNOVACIÓN': 3,
  'BENEFICIOS Y COMPENSACIONES': 2,
  'DINÁMICA DE EQUIPOS': 2,
  'ANÁLISIS DE RIESGOS': 3,
  'PLANIFICACIÓN ESTRATÉGICA': 3,
  'SEMINARIOS DE NEGOCIOS INTERNACIONALES': 2,
  'FINANZAS AVANZADAS': 4,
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
      int creditos = creditosCursosAdmin[curso] ?? 0;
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
                  final creditos = creditosCursosAdmin[curso] ?? 0;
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
