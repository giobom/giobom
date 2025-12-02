import 'package:flutter/material.dart';
import 'live_data_screen.dart';

enum ConnectionStatus {
  disconnected,
  connecting,
  connected,
}

class ConnectionScreen extends StatefulWidget {
  @override
  State<ConnectionScreen> createState() => _ConnectionScreenState();
}

class _ConnectionScreenState extends State<ConnectionScreen> {
  ConnectionStatus status = ConnectionStatus.disconnected;
  int? selectedIndex;

  // Lista de dispositivos simulados (depois será a lista vinda do Bluetooth)
  final List<String> devices = [
    "ELM327-01",
    "ELM327-Carro",
    "OBD2-Giovanni",
  ];

  String get statusText {
    switch (status) {
      case ConnectionStatus.disconnected:
        return "Desconectado";
      case ConnectionStatus.connecting:
        return "Conectando...";
      case ConnectionStatus.connected:
        return "Conectado";
    }
  }

  Color get statusColor {
    switch (status) {
      case ConnectionStatus.disconnected:
        return Colors.red;
      case ConnectionStatus.connecting:
        return Colors.orange;
      case ConnectionStatus.connected:
        return Colors.green;
    }
  }

  void _onConnectPressed() async {
    if (selectedIndex == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Selecione um dispositivo primeiro")),
      );
      return;
    }

    setState(() {
      status = ConnectionStatus.connecting;
    });

    // Aqui no futuro entra a conexão REAL via Bluetooth.
    // Por enquanto, só simulamos um delay.
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      status = ConnectionStatus.connected;
    });

    // Depois de "conectado", navegamos para a tela de Live Data
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => LiveDataScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Conexão com ELM327"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status
            Row(
              children: [
                const Text(
                  "Status: ",
                  style: TextStyle(fontSize: 18),
                ),
                Text(
                  statusText,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            const Text(
              "Dispositivos disponíveis:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Lista de dispositivos
            Expanded(
              child: ListView.builder(
                itemCount: devices.length,
                itemBuilder: (context, index) {
                  final selected = selectedIndex == index;
                  return ListTile(
                    title: Text(devices[index]),
                    leading: Icon(
                      selected ? Icons.radio_button_checked : Icons.radio_button_off,
                      color: selected ? Colors.blue : null,
                    ),
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // Botão de conectar
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed:
                    status == ConnectionStatus.connecting ? null : _onConnectPressed,
                child: status == ConnectionStatus.connecting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text("Conectar"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
