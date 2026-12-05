import 'package:flutter/material.dart';
import 'package:flutter_app_1/screen/estudiante_screen.dart';
import 'package:flutter_app_1/screen/paises_screen.dart';
import 'package:flutter_app_1/screen/screen_basico1.dart';
import 'package:flutter_app_1/screen/screen_basico2.dart';
import 'package:flutter_app_1/screen/screen_calculadora.dart';
import 'package:flutter_app_1/screen/screen_formulario.dart';
import 'package:flutter_app_1/screen/screen_preferencias.dart';
import 'package:flutter_app_1/screen/screen_validacion.dart';
import 'package:flutter_app_1/screen/screen_validacion_two.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: PaisesScreen(),
    );
  }
}
