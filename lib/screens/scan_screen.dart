import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  bool isOCRMode = true;
  bool isScanning = false;

  void _toggleScanMode() {
    setState(() {
      isOCRMode = !isOCRMode;
    });
    HapticFeedback.lightImpact();
  }

  void _simulateScan() {
    setState(() {
      isScanning = true;
    });
    
    // Simulate scan delay
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          isScanning = false;
        });
        _showConfirmationDialog();
      }
    });
  }

  void _showConfirmationDialog() {
    showDialog(
      context: context,
      builder: (context) => ConfirmationDialog(
        detectedNumber: '**** **** **** 1234',
        onConfirm: () {
          Navigator.pop(context);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const ResultsScreen()),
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
                children: [
                  // Camera placeholder
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          isOCRMode ? Icons.document_scanner : Icons.qr_code_scanner,
                          size: 80,
                          color: Colors.white54,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          isOCRMode 
                            ? 'Apunta la cámara a la tarjeta'
                            : 'Enfoca el código de barras',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Orange overlay frame
                  Center(
                    child: Container(
                      width: 280,
                      height: isOCRMode ? 180 : 120,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.primary,
                          width: 3,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: isScanning
                        ? Container(
                            decoration: BoxDecoration(
                              //color: AppColors.primary.withOpacity(0.2),
                              color: AppColors.primary.withAlpha((255 * 0.2).round()),
                            ),
                            child: const Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primary,
                              ),
                            ),
                          )
                        : null,
                    ),
                  ),
                  
                  // Corner guides
                  Positioned(
                    left: 50,
                    top: 50,
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        border: const Border(
                          left: BorderSide(color: AppColors.primary, width: 4),
                          top: BorderSide(color: AppColors.primary, width: 4),
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 50,
                    top: 50,
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        border: const Border(
                          right: BorderSide(color: AppColors.primary, width: 4),
                          top: BorderSide(color: AppColors.primary, width: 4),
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 50,
                    bottom: 50,
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        border: const Border(
                          left: BorderSide(color: AppColors.primary, width: 4),
                          bottom: BorderSide(color: AppColors.primary, width: 4),
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 50,
                    bottom: 50,
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        border: const Border(
                          right: BorderSide(color: AppColors.primary, width: 4),
                          bottom: BorderSide(color: AppColors.primary, width: 4),
                        ),
                        borderRadius: BorderRadius.circular(4),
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
              text: isScanning ? 'Escaneando...' : 'Iniciar Escaneo',
              onPressed: isScanning ? null : _simulateScan,
              isPrimary: true,
              icon: isScanning ? null : Icons.camera_alt,
            ),
          ),
        ],
      ),
    );
  }
}