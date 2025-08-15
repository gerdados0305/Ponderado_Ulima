import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:promedios_ul/pages/usuario/usuario_controller.dart';
import 'package:promedios_ul/pages/usuario/usuario_page_contraseña.dart';
import 'package:promedios_ul/pages/usuario/usuario_page_cuenta.dart';
import 'package:promedios_ul/pages/carrera/carrera_page.dart';


class UsuarioPage extends StatelessWidget {
  UsuarioController control = Get.put(UsuarioController());

  Widget _container1(BuildContext context) {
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
          'Ingresa tus datos',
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
              labelText: 'Contraseña',
              icon: Icon(
                Icons.lock
              ),
            ),
          ),

          SizedBox(
            height: 10,
          ),

          ElevatedButton(onPressed:
          () => {
            Navigator.push(context,
            MaterialPageRoute(builder: (context) => CarreraPage())),

          }, 
          child: Text('Iniciar sesion')),

          SizedBox(
            height: 3,
          ),
        
        InkWell(
          onTap: () {
             Navigator.push(context,
              MaterialPageRoute(builder: (context) => UsuarioPageCuenta()),
              );
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '¿No tienes una cuenta?',
                textAlign: TextAlign.center,
                ),

                SizedBox(
                  height: 10,
                ),
                


                Text(
                  'Create una',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.orange,
                    decoration: TextDecoration.underline
                  ),
                )
            ],
          ),
        )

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
            child: _container1(context),
          ),

          Positioned(
            top: 170,     
            right: 140,   
            height: 100,
            width: 100,
            child: 
            Image.asset('assets/images/logo_Ulima.png'),
          ),

          Positioned(
            bottom: 0,     
            right: 80,   
            //height: 100,
            //width: 100,
            child: InkWell(
              onTap: (){
                Navigator.push(context,
                MaterialPageRoute(builder: (context) => UsuarioPageContrasena()));
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '¿Olvidaste tu contraseña?',
                    textAlign: TextAlign.center,
                    ),

                  SizedBox(
                    height: 10,
                  ),

                  Text(
                    'Recuperala aqui',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.orange,
                      decoration: TextDecoration.underline
                    ),
                  )
                ],
              ),
            )
          ),
        ],
      )
    );
  }

}
