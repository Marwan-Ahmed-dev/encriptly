import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class DigitalScrambleText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final Duration duration;

  const DigitalScrambleText({
    super.key,
    required this.text,
    this.style,
    this.duration = const Duration(milliseconds: 400),
  });

  @override
  State<DigitalScrambleText> createState() => _DigitalScrambleTextState();
}

class _DigitalScrambleTextState extends State<DigitalScrambleText> {
  String _displayedText = '';
  Timer? _timer;
  final Random _random = Random();
  final String _scrambleChars = '01#@%&?<>[]{}*^!';

  @override
  void initState() {
    super.initState();
    _displayedText = widget.text;
  }

  @override
  void didUpdateWidget(DigitalScrambleText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text) {
      _startScramble();
    }
  }

  void _startScramble() {
    _timer?.cancel();
    
    int frame = 0;
    const int totalFrames = 10;
    
    _timer = Timer.periodic(const Duration(milliseconds: 40), (timer) {
      setState(() {
        if (frame >= totalFrames) {
          _displayedText = widget.text;
          _timer?.cancel();
        } else {
          // Create a scrambled version of the text
          _displayedText = String.fromCharCodes(
            widget.text.runes.map((rune) {
              if (_random.nextDouble() > (frame / totalFrames)) {
                return _scrambleChars.codeUnitAt(_random.nextInt(_scrambleChars.length));
              }
              return rune;
            }),
          );
          frame++;
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _displayedText,
      style: widget.style,
    );
  }
}
