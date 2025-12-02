import 'package:flutter/material.dart';
import 'dart:async';

class LiveDataScreen extends StatefulWidget {
  @override
  _LiveDataScreenState createState() => _LiveDataScreenState();
}

class _LiveDataScreenState extends State<LiveDataScreen> {
  double rpm = 0;
  int speed = 0;
  double temp = 0;
  double load = 0;

  Timer? timer;

  @override
  void initState() {
    super.initState();

    // Simulação de dados atualizando a cada 1 segundo
    timer = Timer.periodic(Duration(seconds: 1), (_) {
      setState(() {
        rpm = 600 + (3000 * (0.2 + 0.8 * (DateTime.now().second % 10) / 10));
        speed = (DateTime.now().second * 3) % 120;
        temp = 70 + (DateTime.now().second % 10);
        load = (DateTime.now().second * 10) % 100;
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  Widget dataItem(String label, String value) {
    return Container(
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black12,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 18)),
          Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Live Data")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            dataItem("RPM", rpm.toStringAsFixed(0)),
            dataItem("Velocidade (km/h)", speed.toString()),
            dataItem("Temperatura (°C)", temp.toStringAsFixed(0)),
            dataItem("Carga do Motor (%)", load.toStringAsFixed(0)),
          ],
        ),
      ),
    );
  }
}
