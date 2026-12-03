import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TestKameraPage(),
    ),
  );
}

class TestKameraPage extends StatefulWidget {
  const TestKameraPage({super.key});

  @override
  State<TestKameraPage> createState() => _TestKameraPageState();
}

class _TestKameraPageState extends State<TestKameraPage> {
  final ImagePicker picker = ImagePicker();
  File? gambarTerpilih;

  Future<void> ambilFotoDariKamera() async {
    try {
      final XFile? foto = await picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1080,
        imageQuality: 80,
      );

      if (foto != null) {
        setState(() {
          gambarTerpilih = File(foto.path);
        });
      }
    } catch (e) {
      // Tangani error kamera tidak tersedia
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Kamera tidak tersedia: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Test Kamera')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Menampilkan preview foto jika sudah diambil
              if (gambarTerpilih != null)
                Image.file(gambarTerpilih!, height: 300, fit: BoxFit.cover)
              else
                Container(
                  height: 300,
                  width: double.infinity,
                  color: Colors.grey[300],
                  child: const Icon(
                    Icons.camera_alt,
                    size: 80,
                    color: Colors.grey,
                  ),
                ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: ambilFotoDariKamera,
                icon: const Icon(Icons.camera),
                label: const Text('Ambil Foto'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
