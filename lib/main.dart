import 'package:flutter/material.dart';
import 'package:ngoma/home.dart';

Future<void> main() async {
  runApp(MaterialApp(
    theme: ThemeData(fontFamily: 'EB Garamond'),
    title: 'Ngoma',
    home: const Home(),
  ));
}
