// lib/pages/media_page.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

class MediaPage extends StatefulWidget {
  const MediaPage({super.key});

  @override
  State<MediaPage> createState() => _MediaPageState();
}

class _MediaPageState extends State<MediaPage> {
  File? _imageFile;
  VideoPlayerController? _videoController;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickFromGallery() async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _imageFile = File(picked.path);
        _videoController?.pause();
      });
    }
  }

  Future<void> _pickFromCamera() async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.camera);
    if (picked != null) {
      setState(() {
        _imageFile = File(picked.path);
        _videoController?.pause();
      });
    }
  }

  Future<void> _playSampleVideo() async {
    const sampleUrl =
        'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4';
    ;
    _videoController?.dispose();
    _videoController = VideoPlayerController.network(sampleUrl);
    await _videoController!.initialize();
    setState(() {});
    _videoController!.play();
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // jika di tab, jangan include AppBar lagi (adaptasi sesuai kebutuhan)
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _pickFromGallery,
              icon: const Icon(Icons.photo_library),
              label: const Text('Pilih dari Galeri'),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _pickFromCamera,
              icon: const Icon(Icons.camera_alt),
              label: const Text('Ambil dari Kamera'),
            ),
            const SizedBox(height: 12),
            _imageFile != null
                ? Column(
              children: [
                Image.file(_imageFile!, height: 200),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () => setState(() => _imageFile = null),
                  child: const Text('Hapus Gambar'),
                ),
              ],
            )
                : const Text('Belum ada gambar'),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _playSampleVideo,
              icon: const Icon(Icons.play_circle_fill),
              label: const Text('Putar Video Contoh'),
            ),
            const SizedBox(height: 12),
            if (_videoController != null && _videoController!.value.isInitialized)
              AspectRatio(
                aspectRatio: _videoController!.value.aspectRatio,
                child: VideoPlayer(_videoController!),
              ),
          ],
        ),
      ),
    );
  }
}
