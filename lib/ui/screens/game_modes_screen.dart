import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/theme.dart';
import '../widgets/matrix_background.dart';
import 'quiz_screen.dart';

class GameModesScreen extends StatelessWidget {
  const GameModesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TRAINING_SIMULATIONS')),
      body: MatrixBackground(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildGameCard(
                context,
                title: 'Crypto Quiz',
                description: 'Test your theoretical knowledge of cryptography.',
                iconWidget: const FaIcon(FontAwesomeIcons.circleQuestion, color: Colors.blueAccent, size: 40),
                color: Colors.blueAccent,
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizScreen()));
                },
              ),
              const SizedBox(height: 20),
              _buildGameCard(
                context,
                title: 'Challenge Mode',
                description: 'Decrypt given ciphertexts under pressure.',
                iconWidget: const FaIcon(FontAwesomeIcons.skull, color: AppTheme.errorColor, size: 40),
                color: AppTheme.errorColor,
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizScreen(title: 'CHALLENGE SIMULATION')));
                },
              ),
              const SizedBox(height: 20),
              _buildGameCard(
                context,
                title: 'Escape Room',
                description: 'Timer-based multi-level decryption puzzle.',
                iconWidget: const FaIcon(FontAwesomeIcons.doorOpen, color: AppTheme.neonGreen, size: 40),
                color: AppTheme.neonGreen,
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizScreen(title: 'ESCAPE PROTOCOL')));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGameCard(BuildContext context, {required String title, required String description, required Widget iconWidget, required Color color, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.surfaceDark.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.5)),
        ),
        child: Row(
          children: [
            iconWidget,
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(description, style: const TextStyle(color: Colors.white70, fontSize: 14)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
