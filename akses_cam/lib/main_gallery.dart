import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TestGaleriPage(),
    ),
  );
}

class TestGaleriPage extends StatefulWidget {
  const TestGaleriPage({super.key});

  @override
  State<TestGaleriPage> createState() => _TestGaleriPageState();
}

class _TestGaleriPageState extends State<TestGaleriPage> {
  final ImagePicker picker = ImagePicker();
  List<File> daftarGambar = [];

  Future<void> pilihGambarDariGaleri() async {
    try {
      final List<XFile> gambarList = await picker.pickMultiImage(
        imageQuality: 85,
        maxWidth: 1080,
      );

      if (gambarList.isNotEmpty) {
        setState(() {
          daftarGambar = gambarList.map((xfile) => File(xfile.path)).toList();
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Gagal membuka galeri: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Test Multi Gambar Galeri')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton.icon(
              onPressed: pilihGambarDariGaleri,
              icon: const Icon(Icons.photo_library),
              label: const Text('Pilih Gambar dari Galeri'),
            ),
            const SizedBox(height: 16),
            // Menampilkan preview gambar yang dipilih
            Expanded(
              child: daftarGambar.isEmpty
                  ? const Center(child: Text('Belum ada gambar yang dipilih'))
                  : GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 8,
                            mainAxisSpacing: 8,
                          ),
                      itemCount: daftarGambar.length,
                      itemBuilder: (context, index) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            daftarGambar[index],
                            fit: BoxFit.cover,
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
