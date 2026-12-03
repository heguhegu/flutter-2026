import 'package:flutter/material.dart';

import 'notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init(); // Inisialisasi saat aplikasi dibuka
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: NotificationExamplePage());
  }
}

class NotificationExamplePage extends StatefulWidget {
  const NotificationExamplePage({super.key});

  @override
  State<NotificationExamplePage> createState() =>
      _NotificationExamplePageState();
}

class _NotificationExamplePageState extends State<NotificationExamplePage> {
  String _statusIzin = "Belum dicek";

  Future<void> _mintaIzinNotifikasi() async {
    bool isGranted = await NotificationService.requestPermission();
    setState(() {
      _statusIzin = isGranted ? "Izin Diberikan ✅" : "Izin Ditolak ❌";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contoh Akses Notifikasi')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Status Akses: $_statusIzin',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _mintaIzinNotifikasi,
                child: const Text('1. Minta Izin Notifikasi'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  NotificationService.showNotification(
                    id: 1,
                    title: 'Halo dari Flutter!',
                    body: 'Akses notifikasi Android berhasil berjalan.',
                  );
                },
                child: const Text('2. Tampilkan Notifikasi'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
