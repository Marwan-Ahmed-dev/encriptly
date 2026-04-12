import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/theme.dart';
import '../widgets/matrix_background.dart';

class ShareScreen extends StatelessWidget {
  final String textToShare;

  const ShareScreen({super.key, required this.textToShare});

  void _shareViaOS() {
    Share.share(textToShare, subject: 'Encrypted Intercept');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TRANSMIT_DATA'),
      ),
      body: MatrixBackground(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.neonGreen.withValues(alpha: 0.3),
                        blurRadius: 30,
                        spreadRadius: 5,
                      )
                    ],
                  ),
                  child: QrImageView(
                    data: textToShare,
                    version: QrVersions.auto,
                    errorCorrectionLevel: QrErrorCorrectLevel.H,
                    size: 250.0,
                    padding: const EdgeInsets.all(15.0),
                    backgroundColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 40),
                const Text(
                  'SCAN_THIS_CODE_TO_RECEIVE_PAYLOAD',
                  style: TextStyle(
                    color: AppTheme.neonGreen,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'FiraCode',
                  ),
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.share),
                    label: const Text('SHARE_VIA_OS'),
                    onPressed: _shareViaOS,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
