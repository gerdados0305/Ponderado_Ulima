import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UsuarioController extends GetxController{
  
  void gotousuario (BuildContext context , bool isp){
    Navigator.pushNamed(context, '/usuario', arguments: isp);
  }
}