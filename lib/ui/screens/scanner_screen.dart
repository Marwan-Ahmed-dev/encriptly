import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/theme.dart';
import '../widgets/matrix_background.dart';
import '../../providers/cipher_provider.dart';
import 'cipher_screen.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  final MobileScannerController _scannerController = MobileScannerController();
  String _extractedText = '';
  bool _isScanned = false;

  void _onDetect(BarcodeCapture capture) {
    if (_isScanned) return;
    final List<Barcode> barcodes = capture.barcodes;
    if (barcodes.isNotEmpty && barcodes.first.rawValue != null) {
      setState(() {
        _extractedText = barcodes.first.rawValue!;
        _isScanned = true;
      });
      _scannerController.stop();
    }
  }

  void _sendToDecryptor() {
    if (_extractedText.isEmpty) return;

    Provider.of<CipherProvider>(context, listen: false).setInputText(_extractedText);
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const CipherScreen()));
  }

  void _resetScanner() {
    setState(() {
      _extractedText = '';
      _isScanned = false;
    });
    _scannerController.start();
  }

  Future<void> _scanFromGallery() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    
    if (image != null) {
      final capture = await _scannerController.analyzeImage(image.path);
      if (capture != null && capture.barcodes.isNotEmpty) {
        _onDetect(capture);
      } else {
        setState(() {
          _extractedText = 'No valid QR code found in the selected image.';
        });
      }
    }
  }

  @override
  void dispose() {
    _scannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OPTICAL_INTERCEPT_LIVE'),
        actions: [
          IconButton(
            icon: const Icon(Icons.image, color: Colors.white),
            tooltip: 'Scan from Gallery',
            onPressed: _scanFromGallery,
          ),
          IconButton(
            icon: const Icon(Icons.flash_on, color: Colors.amber),
            onPressed: () => _scannerController.toggleTorch(),
          ),
          IconButton(
            icon: const Icon(Icons.cameraswitch, color: AppTheme.neonBlue),
            onPressed: () => _scannerController.switchCamera(),
          ),
        ],
      ),
      body: MatrixBackground(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black,
                    border: Border.all(color: _isScanned ? AppTheme.neonGreen : AppTheme.errorColor, width: 3),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: Stack(
                    children: [
                      MobileScanner(
                        controller: _scannerController,
                        onDetect: _onDetect,
                        errorBuilder: (context, error) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Text(
                                'Camera error: ${error.errorCode}',
                                style: const TextStyle(color: Colors.white),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          );
                        },
                      ),
                      if (!_isScanned)
                        Center(
                          child: Icon(
                            Icons.qr_code_scanner,
                            size: 150,
                            color: Colors.white.withValues(alpha: 0.3),
                          ),
                        ),
                      if (_isScanned)
                        Container(
                          color: Colors.black87,
                          child: const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.check_circle, color: AppTheme.neonGreen, size: 80),
                                SizedBox(height: 10),
                                Text('PAYLOAD LOCKED', style: TextStyle(color: AppTheme.neonGreen, fontSize: 24, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                flex: 1,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceDark.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.amber.withValues(alpha: 0.5)),
                  ),
                  child: SingleChildScrollView(
                    child: Text(
                      _extractedText.isEmpty ? 'Scanning live feed for payloads...' : _extractedText,
                      style: TextStyle(
                        color: _extractedText.isEmpty ? Colors.white54 : Colors.amberAccent,
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              if (_isScanned)
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const FaIcon(FontAwesomeIcons.rotateLeft),
                        label: const Text('RESYNC'),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[800]),
                        onPressed: _resetScanner,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const FaIcon(FontAwesomeIcons.unlockKeyhole),
                        label: const Text('DECRYPT'),
                        style: ElevatedButton.styleFrom(backgroundColor: AppTheme.errorColor),
                        onPressed: _sendToDecryptor,
                      ),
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
