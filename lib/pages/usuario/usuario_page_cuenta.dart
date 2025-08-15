import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:promedios_ul/pages/usuario/usuario_controller.dart';

class UsuarioPageCuenta extends StatelessWidget {
  UsuarioController control = Get.put(UsuarioController());

  Widget _container3(BuildContext context) {
  return Container(
    height: 340,
    width: MediaQuery.of(context).size.width * 0.8,
    margin: EdgeInsets.only(top: 100),
    padding: EdgeInsets.only(top: 5 , left: 10 , right: 20 , bottom: 0),
    decoration: BoxDecoration(
      border: Border.all(
        color: Colors.black,
        width: 1.0,
      )
    ),

    child: Column(
      children: [
        Text(
          'Crear cuenta',
          textAlign: TextAlign.center,
          ),

          SizedBox(
            height: 0,
          ),

          TextField(
            decoration: InputDecoration(
              labelText: 'Nombre y apellido',
              icon: Icon(
                Icons.person
              ),
            ),
          ),

          SizedBox(
            height: 5,
          ),

          TextField(
            decoration: InputDecoration(
              labelText: 'Usuario',
              icon: Icon(
                Icons.person
              ),
            ),
          ),

          SizedBox(
            height: 5,
          ),

          TextField(
            decoration: InputDecoration(
              labelText: 'DNI',
              icon: Icon(
                Icons.badge
              ),
            ),
          ),

          SizedBox(
            height: 5,
          ),

          TextField(
            decoration: InputDecoration(
              labelText: 'Contraseña',
              icon: Icon(
                Icons.lock
              ),
            ),
          ),

          SizedBox(
            height: 20
            ),

          ElevatedButton(onPressed:
          () => {
            //Navigator.push(context,
            //MaterialPageRoute(builder: (context) => UsuarioPageContrasena())),

          }, 
          child: Text('Crear cuenta')),
      ],
    )
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            child: _container3(context),
          ),

          Positioned(
            top: 170,     
            right: 140,   
            height: 100,
            width: 100,
            child: 
            Image.asset('assets/images/logo_Ulima.png'),
          ),
        ],
      )
    );
  }

}