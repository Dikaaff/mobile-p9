import 'dart:io';

import 'package:flutter/material.dart';

import '../models/foto_dokumentasi.dart';

class DetailFotoScreen extends StatelessWidget {
  const DetailFotoScreen({
    super.key,
    required this.foto,
    required this.pathFoto,
  });

  final FotoDokumentasi foto;
  final String pathFoto;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(foto.judul),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: InteractiveViewer(
        child: Center(
          child: Image.file(
            File(pathFoto),
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
