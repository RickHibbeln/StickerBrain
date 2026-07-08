import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../app/core/models/sticker.dart';
import '../../app/core/providers/album_provider.dart';
import '../../app/core/providers/dashboard_provider.dart';
import '../../app/core/services/scanner_engine.dart';
import '../../app/core/services/scanner_filter_service.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final ImagePicker _picker = ImagePicker();
  final ScannerEngine _engine = const ScannerEngine();
  final ScannerFilterService _filter = const ScannerFilterService();

  final Set<String> _processed = {};

  File? _image;
  bool _loading = false;
  String _result = "";

  Future<void> pickImage() async {
    final picked = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 90,
    );

    if (picked == null) return;

    setState(() {
      _image = File(picked.path);
      _loading = true;
      _result = "Lendo imagem...";
    });

    await scanImage(_image!);
  }

  Future<void> scanImage(File file) async {
    final album = context.read<AlbumProvider>();
    final dashboard = context.read<DashboardProvider>();

    try {
      final input = InputImage.fromFile(file);

      final recognizer = TextRecognizer(
        script: TextRecognitionScript.latin,
      );

      final recognized = await recognizer.processImage(input);

      await recognizer.close();

      final recognizedNumbers =
          _engine.extractNumbers(recognized.text);

      final validNumbers =
          album.stickers.map((e) => e.number);

      final numbers = _filter.filter(
        recognizedNumbers,
        validNumbers,
      );

      final added = <String>[];
      final repeated = <String>[];
      final ignored = <String>[];

      final Map<String, Sticker> stickerMap = {
        for (final s in album.stickers) s.number: s,
      };

      for (final number in numbers) {
        if (_processed.contains(number)) {
          continue;
        }

        _processed.add(number);

        final sticker = stickerMap[number];

        if (sticker == null) {
          ignored.add(number);
          continue;
        }

        if (sticker.owned) {
          await album.addRepeated(sticker);
          repeated.add(number);
          continue;
        }

        await album.toggleOwned(sticker);
        added.add(number);
      }

      await dashboard.load();

      if (!mounted) return;

      setState(() {
        _loading = false;

        _result = """
✅ Novas: ${added.isEmpty ? "-" : added.join(", ")}

🔁 Repetidas: ${repeated.isEmpty ? "-" : repeated.join(", ")}

⚠ Ignoradas: ${ignored.isEmpty ? "-" : ignored.join(", ")}
""";
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _loading = false;
        _result = "Erro:\n$e";
      });
    }
  }

  void resetSession() {
    _processed.clear();

    setState(() {
      _image = null;
      _result = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scanner"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: resetSession,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (_image != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  _image!,
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 20),
            if (_loading)
              const Column(
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 12),
                  Text("Processando OCR..."),
                ],
              ),
            if (!_loading)
              Expanded(
                child: SingleChildScrollView(
                  child: Text(
                    _result,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _loading ? null : pickImage,
                icon: const Icon(Icons.camera_alt),
                label: const Text("Escanear Figurinhas"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}