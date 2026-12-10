import 'package:flutter/material.dart';

import 'primera_pantalla.dart';

void main() => runApp(
  const MaterialApp(
    debugShowCheckedModeBanner: false, // Opcional: quita la etiqueta de debug
    home: PrimeraPantalla(),
  ),
);