import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:lg_task2_basic/ssh_service.dart';
import 'package:lg_task2_basic/lg_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LGController(),
    );
  }
}

class LGController extends StatefulWidget {
  const LGController({super.key});

  @override
  State<LGController> createState() => _LGControllerState();
}

class _LGControllerState extends State<LGController> {
  final SSHService ssh = SSHService();
  late LGService lg;

  String status = "Not connected";
  bool connected = false;

  @override
  void initState() {
    super.initState();
    lg = LGService(ssh);
  }

  Future<void> connectToLG() async {
    try {
      setState(() {
        status = "Connecting...";
      });

      await ssh.connect(
        host: "192.168.1.8",
        port: 22,
        username: "lg",
        password: "123",
      );
      await lg.uploadLogoFromFlutter();
      await lg.writeLogoOverlayPortable();

      setState(() {
        connected = true;
        status = "Connected to LG";
      });
    } catch (e) {
      setState(() {
        status = "Connection failed: $e";
      });
    }
  }

  Widget actionButton({
    required String text,
    required Future<void> Function() onPressed,
    Color? color,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        onPressed: connected
            ? () {
                onPressed();
              }
            : null,
        child: Text(text, style: const TextStyle(fontSize: 16)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("LG Task-2 Basic Controller"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text("Status: $status"),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: connectToLG,
              child: const Text("Connect to LG"),
            ),
            const SizedBox(height: 30),
            actionButton(
              text: "Send KML 1 (Delhi)",
              onPressed: () async {
                String kml = await rootBundle.loadString('assets/kml/kml1.kml');
                await lg.uploadKml1Asset(kml);
                await lg.flyDelhi();
              },
              color: Colors.blue,
            ),
            const SizedBox(height: 15),
            actionButton(
              text: "Send KML 2 (New York)",
              onPressed: () async {
                String kml = await rootBundle.loadString('assets/kml/kml2.kml');
                await lg.uploadKml2Asset(kml);
                await lg.flyNewYork();
              },
              color: Colors.green,
            ),
            const SizedBox(height: 15),
            actionButton(
              text: "Clear View",
              onPressed: () async {
                await lg.clearView();
              },
              color: Colors.red,
            ),
            actionButton(
              text: "Show 3D Pyramid",
              onPressed: () async {
                await lg.showPyramid();
                await lg.flyDelhi();
              },
              color: Colors.white,
            ),
            const SizedBox(height: 15),
            actionButton(
              text: "Show LG Logo",
              onPressed: () async {
                await lg.showLogo();
              },
              color: Colors.orange,
            ),
            const SizedBox(height: 15),
            actionButton(
              text: "Clear Logo",
              onPressed: () async {
                await lg.clearLogo();
              },
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
