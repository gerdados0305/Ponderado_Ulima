import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:promedios_ul/components/nav_bar.dart';
import 'package:promedios_ul/pages/cursos/cursos_Admin.dart';
import 'package:promedios_ul/pages/cursos/cursos_Ambiental.dart';
import 'package:promedios_ul/pages/cursos/cursos_Arqui.dart';
import 'package:promedios_ul/pages/cursos/cursos_Civil.dart';
import 'package:promedios_ul/pages/cursos/cursos_Comunica.dart';
import 'package:promedios_ul/pages/cursos/cursos_Conta.dart';
import 'package:promedios_ul/pages/cursos/cursos_Derecho.dart';
import 'package:promedios_ul/pages/cursos/cursos_Economia.dart';
import 'package:promedios_ul/pages/cursos/cursos_Industrial.dart';
import 'package:promedios_ul/pages/cursos/cursos_Marketing.dart';
import 'package:promedios_ul/pages/cursos/cursos_Mecatronica.dart';
import 'package:promedios_ul/pages/cursos/cursos_Negocios.dart';
import 'package:promedios_ul/pages/cursos/cursos_Psicologia.dart';
import 'package:promedios_ul/pages/cursos/cursos_Sistemas.dart';

class CarreraPage extends StatelessWidget {
  Widget _carrera(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Primera columna de botones
            Expanded(
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () => {
                      Navigator.push(context, 
                      MaterialPageRoute(builder: (context) => CursosAdmin(context)))
                    },

                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 170),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      backgroundColor: const Color.fromARGB(255, 157, 200, 236),
                      padding: EdgeInsets.zero, // elimina padding extra
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 100,
                          child: Image.asset(
                            'assets/images/Admin_Carrera.jpg',
                            fit: BoxFit.cover, // ajusta al ancho
                          ),
                        ),
                        SizedBox(height: 8), // espacio reducido entre imagen y texto
                        Text(
                          'Administracion',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => {
                      Navigator.push(context, 
                      MaterialPageRoute(builder: (context) => CursosArqui(context)))
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 170),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      backgroundColor: const Color.fromARGB(255, 157, 200, 236),
                      padding: EdgeInsets.zero, // elimina padding extra
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 100,
                          child: Image.asset(
                            'assets/images/Arquitectura_Carrera.jpg',
                            fit: BoxFit.cover, // ajusta al ancho
                          ),
                        ),
                        SizedBox(height: 8), // espacio reducido entre imagen y texto
                        Text(
                          'Arquitectura',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => {
                      Navigator.push(context, 
                      MaterialPageRoute(builder: (context) => CursosConta(context)))
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 170),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      backgroundColor: const Color.fromARGB(255, 157, 200, 236),
                      padding: EdgeInsets.zero, // elimina padding extra
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 100,
                          child: Image.asset(
                            'assets/images/Contabilidad_Carrera.jpeg',
                            fit: BoxFit.cover, // ajusta al ancho
                          ),
                        ),
                        SizedBox(height: 8), // espacio reducido entre imagen y texto
                        Text(
                          'Contabilidad',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => {
                      Navigator.push(context, 
                      MaterialPageRoute(builder: (context) => CursosAmbiental(context)))
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 170),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      backgroundColor: const Color.fromARGB(255, 157, 200, 236),
                      padding: EdgeInsets.zero, // elimina padding extra
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 100,
                          child: Image.asset(
                            'assets/images/Ambiental_Carrera.jpg',
                            fit: BoxFit.cover, // ajusta al ancho
                          ),
                        ),
                        SizedBox(height: 8), // espacio reducido entre imagen y texto
                        Text(
                          'Ingenieria Ambiental',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                      onPressed: () => {
                      Navigator.push(context, 
                      MaterialPageRoute(builder: (context) => CursosIndustrial(context)))
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 170),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      backgroundColor: const Color.fromARGB(255, 157, 200, 236),
                      padding: EdgeInsets.zero, // elimina padding extra
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 100,
                          child: Image.asset(
                            'assets/images/Industrial_Carrera.webp',
                            fit: BoxFit.cover, // ajusta al ancho
                          ),
                        ),
                        SizedBox(height: 8), // espacio reducido entre imagen y texto
                        Text(
                          'Ingenieria Industrial',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => {
                      Navigator.push(context, 
                      MaterialPageRoute(builder: (context) => CursosMecatronica(context)))
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 170),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      backgroundColor: const Color.fromARGB(255, 157, 200, 236),
                      padding: EdgeInsets.zero, // elimina padding extra
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 100,
                          child: Image.asset(
                            'assets/images/Mecatronica_Carrera.webp',
                            fit: BoxFit.cover, // ajusta al ancho
                          ),
                        ),
                        SizedBox(height: 8), // espacio reducido entre imagen y texto
                        Text(
                          'Ingenieria Mecatronica',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => {
                      Navigator.push(context, 
                      MaterialPageRoute(builder: (context) => CursosNegocios(context)))
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 170),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      backgroundColor: const Color.fromARGB(255, 157, 200, 236),
                      padding: EdgeInsets.zero, // elimina padding extra
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 100,
                          child: Image.asset(
                            'assets/images/Negocios_internacionales_Carrera.jpg',
                            fit: BoxFit.cover, // ajusta al ancho
                          ),
                        ),
                        SizedBox(height: 8), // espacio reducido entre imagen y texto
                        Text(
                          'Negocios intenacionales',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(width: 16),

            // Segunda columna de botones
            Expanded(
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () => {
                      Navigator.push(context, 
                      MaterialPageRoute(builder: (context) => CursosEconomia(context)))
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 170),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      backgroundColor: const Color.fromARGB(255, 157, 200, 236),
                      padding: EdgeInsets.zero, // elimina padding extra
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 100,
                          child: Image.asset(
                            'assets/images/Economia_Carrera.jpg',
                            fit: BoxFit.cover, // ajusta al ancho
                          ),
                        ),
                        SizedBox(height: 8), // espacio reducido entre imagen y texto
                        Text(
                          'Economia',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => {
                      Navigator.push(context, 
                      MaterialPageRoute(builder: (context) => CursosComunica(context)))
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 170),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      backgroundColor: const Color.fromARGB(255, 157, 200, 236),
                      padding: EdgeInsets.zero, // elimina padding extra
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 100,
                          child: Image.asset(
                            'assets/images/Comunica_Carrera.png',
                            fit: BoxFit.cover, // ajusta al ancho
                          ),
                        ),
                        SizedBox(height: 8), // espacio reducido entre imagen y texto
                        Text(
                          'Comunicaciones',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => {
                      Navigator.push(context, 
                      MaterialPageRoute(builder: (context) => CursosDerecho(context)))
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 170),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      backgroundColor: const Color.fromARGB(255, 157, 200, 236),
                      padding: EdgeInsets.zero, // elimina padding extra
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 100,
                          child: Image.asset(
                            'assets/images/Derecho_Carrera.jpg',
                            fit: BoxFit.cover, // ajusta al ancho
                          ),
                        ),
                        SizedBox(height: 8), // espacio reducido entre imagen y texto
                        Text(
                          'Derecho',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => {
                      Navigator.push(context, 
                      MaterialPageRoute(builder: (context) => CursosCivil(context)))
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 170),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      backgroundColor: const Color.fromARGB(255, 157, 200, 236),
                      padding: EdgeInsets.zero, // elimina padding extra
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 100,
                          child: Image.asset(
                            'assets/images/Civil_Carrera.jpg',
                            fit: BoxFit.cover, // ajusta al ancho
                          ),
                        ),
                        SizedBox(height: 8), // espacio reducido entre imagen y texto
                        Text(
                          'Ingenieria Civil',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => {
                      Navigator.push(context, 
                      MaterialPageRoute(builder: (context) => CursosSistemas(context)))
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 170),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      backgroundColor: const Color.fromARGB(255, 157, 200, 236),
                      padding: EdgeInsets.zero, // elimina padding extra
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 100,
                          child: Image.asset(
                            'assets/images/Sistemas_Carrera.webp',
                            fit: BoxFit.cover, // ajusta al ancho
                          ),
                        ),
                        SizedBox(height: 8), // espacio reducido entre imagen y texto
                        Text(
                          'Ingenieria de Sistemas',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => {
                      Navigator.push(context, 
                      MaterialPageRoute(builder: (context) => CursosMarketing(context)))
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 170),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      backgroundColor: const Color.fromARGB(255, 157, 200, 236),
                      padding: EdgeInsets.zero, // elimina padding extra
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 100,
                          child: Image.asset(
                            'assets/images/Marketing_Carrera.jpg',
                            fit: BoxFit.cover, // ajusta al ancho
                          ),
                        ),
                        SizedBox(height: 8), // espacio reducido entre imagen y texto
                        Text(
                          'Marketing',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => {
                      Navigator.push(context, 
                      MaterialPageRoute(builder: (context) => CursosPsicologia(context)))
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 170),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      backgroundColor: const Color.fromARGB(255, 157, 200, 236),
                      padding: EdgeInsets.zero, // elimina padding extra
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 100,
                          child: Image.asset(
                            'assets/images/Psicologia_Carrera.jpg',
                            fit: BoxFit.cover, // ajusta al ancho
                          ),
                        ),
                        SizedBox(height: 8), // espacio reducido entre imagen y texto
                        Text(
                          'Psicologia',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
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
            child: _carrera(context),
          ),
        ],
      )
    );
  }

}

