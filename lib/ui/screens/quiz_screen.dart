import 'dart:async';
import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../widgets/matrix_background.dart';

enum Difficulty { easy, medium, hard }

class Question {
  final String text;
  final List<String> options;
  final int correctIndex;
  final Difficulty difficulty;

  Question(this.text, this.options, this.correctIndex, this.difficulty);
}

class QuizScreen extends StatefulWidget {
  final String? title;
  const QuizScreen({super.key, this.title});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _answered = false;
  int? _selectedIndex;
  
  List<Question> _activeQuestions = [];
  Timer? _escapeTimer;
  int _timeLeft = 60; // 60 seconds for Escape Room

  final List<Question> _allQuestions = [
    Question('Which cipher uses E(x) = (x + k) mod 26?', ['Vigenère', 'RSA', 'Caesar', 'Rail Fence'], 2, Difficulty.easy),
    Question('What type of cipher is Vigenère?', ['Transposition', 'Polyalphabetic', 'Monoalphabetic', 'Hashing'], 1, Difficulty.medium),
    Question('Which cipher alters arrangement without changing characters?', ['Caesar', 'Vigenère', 'Affine', 'Rail Fence'], 3, Difficulty.easy),
    Question('In a standard Caesar Brute Force, how many keys are tested?', ['25', '26', 'Infinite', '128'], 0, Difficulty.easy),
    Question('What is the key space of a simple substitution cipher?', ['26', '26!', '2^128', '256'], 1, Difficulty.hard),
    Question('Which of these is NOT a symmetric cipher?', ['AES', 'DES', 'RSA', 'Blowfish'], 2, Difficulty.medium),
    Question('In Rail Fence cipher of depth 2, the word "HACK" becomes:', ['HKCA', 'AHCK', 'HCAK', 'KCAH'], 2, Difficulty.hard),
    Question('Which attack uses character frequencies?', ['Brute Force', 'Timing Attack', 'Frequency Analysis', 'Known Plaintext'], 2, Difficulty.medium),
    Question('Which cipher relies on a keyword to generate shifting offsets?', ['Caesar', 'RSA', 'Vigenère', 'Rail Fence'], 2, Difficulty.easy),
    Question('What mathematical concept is RSA built upon?', ['Calculus', 'Geometry', 'Prime Factorization', 'Trigonometry'], 2, Difficulty.hard),
    Question('What describes Kerckhoffs\'s principle?', ['Keep algorithms secret', 'Keep keys secret', 'Use longer keys', 'Symmetric is better'], 1, Difficulty.hard),
  ];

  @override
  void initState() {
    super.initState();
    _setupModes();
  }

  void _setupModes() {
    if (widget.title == 'CHALLENGE SIMULATION') {
      _activeQuestions = _allQuestions.where((q) => q.difficulty == Difficulty.hard).toList();
    } else {
      _activeQuestions = List.from(_allQuestions);
    }
    _activeQuestions.shuffle();
    
    // Limit to 5 random questions max per quiz
    if (_activeQuestions.length > 5) {
      _activeQuestions = _activeQuestions.sublist(0, 5);
    }

    if (widget.title == 'ESCAPE PROTOCOL') {
      _startTimer();
    }
  }

  void _startTimer() {
    _escapeTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() {
        if (_timeLeft > 0) {
          _timeLeft--;
        } else {
          _escapeTimer?.cancel();
          _showResults(timeout: true);
        }
      });
    });
  }

  @override
  void dispose() {
    _escapeTimer?.cancel();
    super.dispose();
  }

  void _submitAnswer(int index) {
    if (_answered) return;
    
    setState(() {
      _answered = true;
      _selectedIndex = index;
      if (index == _activeQuestions[_currentQuestionIndex].correctIndex) {
        _score += 10;
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      if (_currentQuestionIndex < _activeQuestions.length - 1) {
        setState(() {
          _currentQuestionIndex++;
          _answered = false;
          _selectedIndex = null;
        });
      } else {
        _showResults();
      }
    });
  }

  void _showResults({bool timeout = false}) {
    _escapeTimer?.cancel();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surfaceDark,
        title: Text(timeout ? 'TIME EXPIRED' : 'SIMULATION COMPLETE', style: TextStyle(color: timeout ? AppTheme.errorColor : AppTheme.neonBlue)),
        content: Text('Final Score: $_score / ${_activeQuestions.length * 10}', style: const TextStyle(color: Colors.white, fontSize: 18)),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Exit quiz
            },
            child: const Text('RETURN TO BASE', style: TextStyle(color: AppTheme.neonGreen)),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_activeQuestions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.title ?? 'QUIZ')),
        body: const Center(child: CircularProgressIndicator(color: AppTheme.neonGreen)),
      );
    }
    
    final question = _activeQuestions[_currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title ?? 'QUIZ: Q${_currentQuestionIndex + 1}/${_activeQuestions.length}'),
        actions: [
          if (widget.title == 'ESCAPE PROTOCOL')
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Center(
                child: Text('TIME: $_timeLeft s', style: TextStyle(color: _timeLeft < 10 ? AppTheme.errorColor : Colors.amber, fontWeight: FontWeight.bold)),
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Center(child: Text('SCORE: $_score', style: const TextStyle(color: AppTheme.neonGreen, fontWeight: FontWeight.bold))),
          )
        ],
      ),
      body: MatrixBackground(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceDark.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.neonBlue),
                ),
                child: Text(
                  question.text,
                  style: const TextStyle(color: Colors.white, fontSize: 20, height: 1.5, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 40),
              ...List.generate(question.options.length, (index) {
                Color btnColor = AppTheme.surfaceDark.withValues(alpha: 0.7);
                Color borderColor = Colors.white24;

                if (_answered) {
                  if (index == question.correctIndex) {
                    btnColor = AppTheme.neonGreen.withValues(alpha: 0.5);
                    borderColor = AppTheme.neonGreen;
                  } else if (index == _selectedIndex) {
                    btnColor = AppTheme.errorColor.withValues(alpha: 0.5);
                    borderColor = AppTheme.errorColor;
                  }
                }

                return GestureDetector(
                  onTap: () => _submitAnswer(index),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: btnColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: borderColor),
                    ),
                    child: Text(
                      question.options[index],
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
