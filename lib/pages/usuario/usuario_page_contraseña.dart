import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:promedios_ul/pages/usuario/usuario_controller.dart';
//import 'package:';

class UsuarioPageContrasena extends StatelessWidget {
  UsuarioController control = Get.put(UsuarioController());

  Widget _container2(BuildContext context) {
  return Container(
    height: 240,
    width: MediaQuery.of(context).size.width * 0.8,
    //margin: EdgeInsets.only(left: 40 , top: 290),
    padding: EdgeInsets.only(top: 5 , left: 10 , right: 20),
    decoration: BoxDecoration(
      border: Border.all(
        color: Colors.black,
        width: 1.0,
      )
    ),

    child: Column(
      children: [
        Text(
          'Recuperar contraseña',
          textAlign: TextAlign.center,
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
            height: 10,
          ),

          TextField(
            decoration: InputDecoration(
              labelText: 'DNI',
              icon: Icon(
                Icons.lock
              ),
            ),
          ),

          SizedBox(
            height: 15,
          ),

          ElevatedButton(onPressed:
          () => {
            showDialog(
              context: context, 
              builder: (BuildContext context) {
                return AlertDialog(
                  backgroundColor: Colors.orange,
                  title: Text(
                    'Tu contraseña es:',
                    textAlign: TextAlign.center,
                    ),
                );
              }
            )
          }, 
          child: Text('Ver mi contraseña')),

          SizedBox(
            height: 3,
          ),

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
            child: _container2(context),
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