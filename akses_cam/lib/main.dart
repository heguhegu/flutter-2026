import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

//
//Poin Penting pada Kode
//• ImageSource.camera & ImageSource.gallery: Parameter ini menentukan sumber media yang dibuka oleh method pickImage.
//• XFile ke File: image_picker mengembalikan objek XFile, yang kemudian dikonversi menjadi File(pickedFile.path) agar bisa ditampilkan menggunakan widget Image.file().
//• imageQuality: Parameter opsional untuk memperkecil ukuran file secara otomatis saat gambar diambil, sangat berguna sebelum proses upload ke server.

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CameraGalleryExample(),
    ),
  );
}

class CameraGalleryExample extends StatefulWidget {
  const CameraGalleryExample({super.key});

  @override
  State<CameraGalleryExample> createState() => _CameraGalleryExampleState();
}

class _CameraGalleryExampleState extends State<CameraGalleryExample> {
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  // Fungsi untuk mengambil gambar dari Kamera atau Galeri
  Future<void> _pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(
      source: source,
      imageQuality:
          80, // Kompresi kualitas gambar (0-100) agar tidak terlalu berat
    );

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kamera & Galeri Sederhana')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Area preview gambar
              Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey),
                ),
                child: _selectedImage != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(_selectedImage!, fit: BoxFit.cover),
                      )
                    : const Center(child: Text('Belum ada gambar dipilih')),
              ),
              const SizedBox(height: 24),

              // Tombol Kamera & Galeri
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _pickImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Kamera'),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton.icon(
                    onPressed: () => _pickImage(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Galeri'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
