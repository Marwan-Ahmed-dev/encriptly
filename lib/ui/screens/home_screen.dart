import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/theme.dart';
import 'cipher_screen.dart';
import 'history_screen.dart';
import 'playground_screen.dart';
import 'ai_assistant_screen.dart';
import 'scanner_screen.dart';
import 'game_modes_screen.dart';
import 'code_builder_screen.dart';
import 'learning_hub_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ENCRIPTLY //'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                _buildHeader(),
                const SizedBox(height: 40),
                Text(
                  'SYSTEM_MODULES',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppTheme.neonGreen,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                ),
                const SizedBox(height: 20),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.85,
                  children: [
                    _buildModuleCard(
                      context,
                      title: 'Core Ciphers',
                      subtitle: 'Caesar, Vigenère, Rail Fence',
                      iconWidget: const FaIcon(FontAwesomeIcons.lock, color: AppTheme.neonBlue, size: 28),
                      color: AppTheme.neonBlue,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const CipherScreen()),
                        );
                      },
                    ),
                    _buildModuleCard(
                      context,
                      title: 'Learning Hub',
                      subtitle: 'Master the protocols',
                      iconWidget: const FaIcon(FontAwesomeIcons.bookOpen, color: AppTheme.neonGreen, size: 28),
                      color: AppTheme.neonGreen,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const LearningHubScreen()),
                        );
                      },
                    ),
                    _buildModuleCard(
                      context,
                      title: 'AI Assistant',
                      subtitle: 'Cryptanalysis & Guesses',
                      iconWidget: const FaIcon(FontAwesomeIcons.robot, color: AppTheme.neonPurple, size: 28),
                      color: AppTheme.neonPurple,
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const AIAssistantScreen()));
                      },
                    ),
                    _buildModuleCard(
                      context,
                      title: 'Scan & Decrypt',
                      subtitle: 'Optical Intercept OCR',
                      iconWidget: const FaIcon(FontAwesomeIcons.camera, color: Colors.amber, size: 28),
                      color: Colors.amber,
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const ScannerScreen()));
                      },
                    ),
                    _buildModuleCard(
                      context,
                      title: 'Game Modes',
                      subtitle: 'Quiz & Challenge',
                      iconWidget: const FaIcon(FontAwesomeIcons.gamepad, color: Colors.deepOrangeAccent, size: 28),
                      color: Colors.deepOrangeAccent,
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const GameModesScreen()));
                      },
                    ),
                    _buildModuleCard(
                      context,
                      title: 'History Logs',
                      subtitle: 'Saved operations',
                      iconWidget: const FaIcon(FontAwesomeIcons.book, color: Colors.tealAccent, size: 28),
                      color: Colors.tealAccent,
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const HistoryScreen()));
                      },
                    ),
                    _buildModuleCard(
                      context,
                      title: 'Playground',
                      subtitle: 'Chain ciphers',
                      iconWidget: const FaIcon(FontAwesomeIcons.flask, color: Colors.pinkAccent, size: 28),
                      color: Colors.pinkAccent,
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const PlaygroundScreen()));
                      },
                    ),
                    _buildModuleCard(
                      context,
                      title: 'Custom Cipher',
                      subtitle: 'Build from scratch',
                      iconWidget: const FaIcon(FontAwesomeIcons.hammer, color: Colors.orange, size: 28),
                      color: Colors.orange,
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const CodeBuilderScreen()));
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.neonGreen.withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.neonGreen.withValues(alpha: 0.05),
            blurRadius: 20,
            spreadRadius: -5,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 40,
            child: DefaultTextStyle(
              style: const TextStyle(
                fontSize: 24.0,
                color: AppTheme.neonGreen,
                fontWeight: FontWeight.bold,
                fontFamily: 'FiraCode',
              ),
              child: AnimatedTextKit(
                animatedTexts: [
                  TypewriterAnimatedText('Welcome_Agent_'),
                  TypewriterAnimatedText('Initialize_Protocol_'),
                  TypewriterAnimatedText('Secure_Comms_Active_'),
                ],
                repeatForever: true,
                pause: const Duration(milliseconds: 1000),
                displayFullTextOnTap: true,
                stopPauseOnTap: true,
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Explore classical cryptography, learn decryption techniques, and test your skills.',
            style: TextStyle(color: Colors.white70, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildModuleCard(BuildContext context,
      {required String title,
      required String subtitle,
      required Widget iconWidget,
      required Color color,
      required VoidCallback onTap}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        splashColor: color.withValues(alpha: 0.2),
        highlightColor: color.withValues(alpha: 0.1),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color.withValues(alpha: 0.15)),
            color: AppTheme.surfaceDark.withValues(alpha: 0.6),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.05),
                blurRadius: 10,
                spreadRadius: 2,
              )
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                  border: Border.all(color: color.withValues(alpha: 0.2)),
                ),
                child: iconWidget,
              ),
              const Spacer(),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.5),
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
            ],
          ),
        ),
      ),
    );
  }
}
