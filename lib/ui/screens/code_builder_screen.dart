import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../widgets/matrix_background.dart';
import 'share_screen.dart';

class CodeBuilderScreen extends StatefulWidget {
  const CodeBuilderScreen({super.key});

  @override
  State<CodeBuilderScreen> createState() => _CodeBuilderScreenState();
}

class _CodeBuilderScreenState extends State<CodeBuilderScreen> {
  final TextEditingController _inputController = TextEditingController();
  String _outputText = '';
  
  // Base alphabet and the custom substitution map
  final String _alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  late List<TextEditingController> _subControllers;

  @override
  void initState() {
    super.initState();
    // Initialize controllers with standard alphabet automatically as default
    _subControllers = List.generate(
      26,
      (index) => TextEditingController(text: _alphabet[index]),
    );
  }

  void _runCustomCipher() {
    String input = _inputController.text.toUpperCase();
    StringBuffer output = StringBuffer();

    for (int i = 0; i < input.length; i++) {
      String char = input[i];
      int alphaIndex = _alphabet.indexOf(char);
      
      if (alphaIndex != -1) {
        String subChar = _subControllers[alphaIndex].text.toUpperCase();
        if (subChar.isEmpty) subChar = char; // fallback if empty
        output.write(subChar.characters.first);
      } else {
        output.write(char); // leave punctuation/spaces
      }
    }

    setState(() {
      _outputText = output.toString();
    });
  }

  void _randomizeCipher() {
    List<String> shuffled = _alphabet.split('')..shuffle();
    for (int i = 0; i < 26; i++) {
      _subControllers[i].text = shuffled[i];
    }
    _runCustomCipher();
  }

  void _resetCipher() {
    for (int i = 0; i < 26; i++) {
      _subControllers[i].text = _alphabet[i];
    }
    _runCustomCipher();
  }

  void _shareMapping() {
    String mappingStr = "ENCRIPTLY CUSTOM MAPPING:\n\n";
    for(int i = 0; i < 26; i++){
       mappingStr += "${_alphabet[i]} -> ${_subControllers[i].text}\n";
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ShareScreen(textToShare: mappingStr)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CUSTOM_CIPHER_CORE'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: AppTheme.errorColor),
            tooltip: 'Reset Mapping',
            onPressed: _resetCipher,
          ),
          IconButton(
            icon: const Icon(Icons.shuffle, color: AppTheme.neonBlue),
            tooltip: 'Randomize Mapping',
            onPressed: _randomizeCipher,
          ),
          IconButton(
            icon: const Icon(Icons.share, color: Colors.amber),
            tooltip: 'Share Mapping',
            onPressed: _shareMapping,
          )
        ],
      ),
      body: MatrixBackground(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _inputController,
                maxLines: 2,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Plaintext Input',
                  fillColor: AppTheme.surfaceDark.withValues(alpha: 0.8),
                ),
                onChanged: (_) => _runCustomCipher(),
              ),
              const SizedBox(height: 20),
              const Text('SUBSTITUTION MAPPING', style: TextStyle(color: AppTheme.neonBlue, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceDark.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 6,
                      childAspectRatio: 0.8,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemCount: 26,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          Text(_alphabet[index], style: const TextStyle(color: AppTheme.neonGreen, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Expanded(
                            child: TextField(
                              controller: _subControllers[index],
                              textAlign: TextAlign.center,
                              maxLength: 1,
                              style: const TextStyle(color: Colors.white, fontSize: 18),
                              decoration: const InputDecoration(
                                counterText: '',
                                contentPadding: EdgeInsets.zero,
                              ),
                              onChanged: (_) => _runCustomCipher(),
                            ),
                          )
                        ],
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceDark.withValues(alpha: 0.9),
                  border: Border.all(color: AppTheme.neonPurple),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('CUSTOM ENCRYPTION OUTPUT:', style: TextStyle(color: AppTheme.neonPurple)),
                    const SizedBox(height: 8),
                    Text(
                      _outputText.isEmpty ? '...' : _outputText,
                      style: const TextStyle(color: Colors.white, fontSize: 18, fontFamily: 'FiraCode'),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
