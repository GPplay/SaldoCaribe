import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../widgets/custom_button.dart';
import '../widgets/confirmation_dialog.dart';
import 'results_screen.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  CameraController? _controller;
  Future<void>? _initializeControllerFuture;
  final TextRecognizer _textRecognizer = TextRecognizer();
  bool _isScanning = false;
  bool isOCRMode = true;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se encontraron cámaras.')),
        );
      }
      return;
    }
    final firstCamera = cameras.first;

    _controller = CameraController(
      firstCamera,
      ResolutionPreset.high,
      enableAudio: false,
    );

    _initializeControllerFuture = _controller!.initialize().then((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _controller?.dispose();
    _textRecognizer.close();
    super.dispose();
  }

  void _scanImage() async {
    if (_isScanning || _controller == null || !_controller!.value.isInitialized) return;

    setState(() {
      _isScanning = true;
    });

    try {
      await _initializeControllerFuture;
      final image = await _controller!.takePicture();
      final inputImage = InputImage.fromFilePath(image.path);
      final recognizedText = await _textRecognizer.processImage(inputImage);

      String? cardNumber = _findCardNumber(recognizedText);

      if (mounted) {
        if (cardNumber != null) {
          _showConfirmationDialog(cardNumber);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text(AppStrings.scanError)),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Ocurrió un error al escanear: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isScanning = false;
        });
      }
    }
  }

  String? _findCardNumber(RecognizedText recognizedText) {
    final RegExp cardRegex = RegExp(r'(\d{4}[\s-]?){3}\d{4}');
    for (TextBlock block in recognizedText.blocks) {
      for (TextLine line in block.lines) {
        String text = line.text.replaceAll(' ', '-');
        if (cardRegex.hasMatch(text)) {
          final match = cardRegex.firstMatch(text);
          if (match != null) {
            return match.group(0)!.replaceAll('-', ' ');
          }
        }
      }
    }
    return null;
  }

  void _showConfirmationDialog(String detectedNumber) {
    showDialog(
      context: context,
      builder: (context) => ConfirmationDialog(
        detectedNumber: detectedNumber,
        onConfirm: () {
          Navigator.pop(context);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => ResultsScreen(cardNumber: detectedNumber),
            ),
          );
        },
        onCancel: () => Navigator.pop(context),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.scanTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Toggle Mode
          Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => isOCRMode = true),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: isOCRMode ? AppColors.primary : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        AppStrings.ocrMode,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isOCRMode ? Colors.white : AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => isOCRMode = false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: !isOCRMode ? AppColors.primary : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        AppStrings.barcodeMode,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: !isOCRMode ? Colors.white : AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Camera View
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  FutureBuilder<void>(
                    future: _initializeControllerFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done &&
                          _controller != null &&
                          _controller!.value.isInitialized) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: CameraPreview(_controller!),
                        );
                      } else {
                        return const Center(child: CircularProgressIndicator());
                      }
                    },
                  ),
                  
                  // Orange overlay frame
                  Container(
                    width: 300,
                    height: 190, // Aspect ratio for a typical card
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.primary.withAlpha((255 * 0.7).round()),
                        width: 4,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),

                  if (_isScanning)
                    Container(
                      decoration: BoxDecoration(
                         color: Colors.black.withAlpha((255 * 0.5).round()),
                         borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          
          // Scan Button
          Padding(
            padding: const EdgeInsets.all(24),
            child: CustomButton(
              text: _isScanning ? 'Escaneando...' : 'Escanear Tarjeta',
              onPressed: _isScanning ||
                      _controller == null ||
                      !_controller!.value.isInitialized
                  ? null
                  : _scanImage,
              isPrimary: true,
              icon: _isScanning ? null : Icons.camera_alt,
            ),
          ),
        ],
      ),
    );
  }
}