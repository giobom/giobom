import 'package:flutter/material.dart';
import 'ui/screens/connection_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'OBD Scanner',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ConnectionScreen(),
    );
  }
}

