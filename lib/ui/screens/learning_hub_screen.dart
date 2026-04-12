import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import '../../core/theme.dart';
import '../widgets/matrix_background.dart';
import 'quiz_screen.dart';

class LearningHubScreen extends StatefulWidget {
  const LearningHubScreen({super.key});

  @override
  State<LearningHubScreen> createState() => _LearningHubScreenState();
}

class _LearningHubScreenState extends State<LearningHubScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<SlideData> _slides = [
    SlideData(
      title: 'CRYPTOGRAPHY_101',
      subtitle: 'The Art of Secret Writing',
      content: 'Cryptography is the practice and study of techniques for secure communication in the presence of adversarial behavior.',
      icon: FontAwesomeIcons.userSecret,
      color: AppTheme.neonBlue,
    ),
    SlideData(
      title: 'CAESAR_SHIFT',
      subtitle: 'Ancient Substitution',
      content: 'One of the simplest ciphers. Each letter in the plaintext is replaced by a letter some fixed number of positions down the alphabet.',
      icon: FontAwesomeIcons.crown,
      color: AppTheme.neonGreen,
    ),
    SlideData(
      title: 'VIGENÈRE_CIPHER',
      subtitle: 'Polyalphabetic Mastery',
      content: 'Unlike Caesar, Vigenère uses a keyword to vary the shift for each letter, making frequency analysis much harder.',
      icon: FontAwesomeIcons.key,
      color: AppTheme.neonPurple,
    ),
    SlideData(
      title: 'DATA_INTEGRITY',
      subtitle: 'Modern Security',
      content: 'In the digital age, cryptography ensures not just secrecy, but also that data hasn\'t been tampered with.',
      icon: FontAwesomeIcons.shieldHalved,
      color: Colors.amber,
    ),
    SlideData(
      title: 'MISSION_READY',
      subtitle: 'Final Assessment',
      content: 'You have reviewed the basic protocols. It is time to test your knowledge in the simulation chamber.',
      icon: FontAwesomeIcons.terminal,
      color: AppTheme.errorColor,
      isLast: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          MatrixBackground(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) => setState(() => _currentPage = index),
              itemCount: _slides.length,
              itemBuilder: (context, index) => _buildSlide(_slides[index]),
            ),
          ),
          _buildNavigationOverlay(),
        ],
      ),
    );
  }

  Widget _buildSlide(SlideData slide) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FaIcon(slide.icon, size: 80, color: slide.color),
          const SizedBox(height: 40),
          Text(
            slide.title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: slide.color,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              letterSpacing: 4,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            slide.subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 18,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.surfaceDark.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: slide.color.withValues(alpha: 0.3)),
            ),
            child: AnimatedTextKit(
              key: ValueKey(slide.title),
              animatedTexts: [
                TypewriterAnimatedText(
                  slide.content,
                  textAlign: TextAlign.center,
                  textStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    height: 1.5,
                    fontFamily: 'FiraCode',
                  ),
                  speed: const Duration(milliseconds: 50),
                ),
              ],
              isRepeatingAnimation: false,
            ),
          ),
          if (slide.isLast) ...[
            const SizedBox(height: 60),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.errorColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizScreen(title: 'FINAL ASSESSMENT')));
              },
              child: const Text(
                'START SIMULATION',
                style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildNavigationOverlay() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white54),
                  onPressed: () => Navigator.pop(context),
                ),
                Text(
                  'PHASE ${_currentPage + 1}/${_slides.length}',
                  style: const TextStyle(color: Colors.white54, fontWeight: FontWeight.bold, letterSpacing: 2),
                ),
                const SizedBox(width: 48), // Spacer for balance
              ],
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_currentPage > 0)
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: AppTheme.neonBlue),
                    onPressed: () => _pageController.previousPage(duration: const Duration(milliseconds: 500), curve: Curves.easeInOut),
                  )
                else
                  const SizedBox(width: 48),
                Row(
                  children: List.generate(
                    _slides.length,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _currentPage == index ? 12 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _currentPage == index ? AppTheme.neonBlue : Colors.white24,
                      ),
                    ),
                  ),
                ),
                if (_currentPage < _slides.length - 1)
                  IconButton(
                    icon: const Icon(Icons.arrow_forward_ios, color: AppTheme.neonBlue),
                    onPressed: () => _pageController.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.easeInOut),
                  )
                else
                  const SizedBox(width: 48),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SlideData {
  final String title;
  final String subtitle;
  final String content;
  final dynamic icon;
  final Color color;
  final bool isLast;

  SlideData({
    required this.title,
    required this.subtitle,
    required this.content,
    required this.icon,
    required this.color,
    this.isLast = false,
  });
}
