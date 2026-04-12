import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../services/ai_service.dart';
import '../widgets/matrix_background.dart';

class AIAssistantScreen extends StatefulWidget {
  const AIAssistantScreen({super.key});

  @override
  State<AIAssistantScreen> createState() => _AIAssistantScreenState();
}

class _AIAssistantScreenState extends State<AIAssistantScreen> {
  final TextEditingController _controller = TextEditingController();
  final AIService _aiService = AIService();
  bool _isLoading = false;
  String _response = '';

  void _analyze() async {
    if (_controller.text.isEmpty) return;
    
    setState(() {
      _isLoading = true;
      _response = '';
    });

    final output = await _aiService.analyzeCipher(_controller.text);

    setState(() {
      _isLoading = false;
      _response = output;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI_CRYPTANALYST'),
      ),
      body: MatrixBackground(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              TextField(
                controller: _controller,
                maxLines: 4,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Encrypted Intercept',
                  hintText: 'Paste the ciphertext here for analysis...',
                  fillColor: AppTheme.surfaceDark.withOpacity(0.8),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.analytics),
                  label: const Text('INITIATE ANALYSIS'),
                  onPressed: _isLoading ? null : _analyze,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceDark.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.neonPurple.withOpacity(0.5)),
                  ),
                  child: _isLoading
                      ? const Center(
                          child: CircularProgressIndicator(color: AppTheme.neonPurple),
                        )
                      : SingleChildScrollView(
                          child: Text(
                            _response.isEmpty ? 'Awaiting intercept data...' : _response,
                            style: TextStyle(
                              color: _response.isEmpty ? Colors.white54 : AppTheme.neonBlue,
                              fontSize: 16,
                              height: 1.5,
                            ),
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
