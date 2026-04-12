import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter/services.dart';

import '../../core/theme.dart';
import '../../providers/cipher_provider.dart';
import '../../services/cipher_service.dart';
import '../../services/history_service.dart';
import '../widgets/matrix_background.dart';
import '../widgets/digital_scramble_text.dart';
import 'share_screen.dart';

class CipherScreen extends StatefulWidget {
  const CipherScreen({super.key});

  @override
  State<CipherScreen> createState() => _CipherScreenState();
}

class _CipherScreenState extends State<CipherScreen> {
  final TextEditingController _inputController = TextEditingController();
  final TextEditingController _keyController = TextEditingController(text: '3');

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<CipherProvider>(context, listen: false);
    _inputController.text = provider.inputText;
    _keyController.text = provider.keyString;
  }

  @override
  void dispose() {
    _inputController.dispose();
    _keyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MatrixBackground(
        child: SafeArea(
          child: Column(
            children: [
              _buildTopBar(context),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildCipherSelector(context),
                      const SizedBox(height: 20),
                      _buildModeToggle(context),
                      const SizedBox(height: 20),
                      _buildInputArea(context),
                      const SizedBox(height: 20),
                      _buildKeyArea(context),
                      const SizedBox(height: 20),
                      _buildOutputArea(context),
                      const SizedBox(height: 20),
                      Consumer<CipherProvider>(
                        builder: (context, provider, child) {
                          if (provider.showDeveloperMode) {
                            return _buildDeveloperArea(context, provider);
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                      const SizedBox(height: 20),
                      Consumer<CipherProvider>(
                        builder: (context, provider, child) {
                          if (provider.selectedCipher == CipherType.caesar) {
                            return _buildBruteForceAction(context, provider);
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: AppTheme.neonGreen),
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            'CIPHER_MODULE',
            style: TextStyle(
              color: AppTheme.neonGreen,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          IconButton(
            icon: Provider.of<CipherProvider>(context).showDeveloperMode 
                  ? const FaIcon(FontAwesomeIcons.laptopCode, color: AppTheme.neonBlue, size: 20)
                  : const FaIcon(FontAwesomeIcons.code, color: AppTheme.neonBlue, size: 20),
            tooltip: 'Toggle Developer Mode',
            onPressed: () {
              Provider.of<CipherProvider>(context, listen: false).toggleDeveloperMode();
            },
          )
        ],
      ),
    );
  }

  Widget _buildCipherSelector(BuildContext context) {
    return Consumer<CipherProvider>(
      builder: (context, provider, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppTheme.surfaceDark.withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.neonGreen.withValues(alpha: 0.3)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<CipherType>(
              value: provider.selectedCipher,
              isExpanded: true,
              dropdownColor: AppTheme.surfaceDark,
              icon: const Icon(Icons.arrow_drop_down, color: AppTheme.neonGreen),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontFamily: 'FiraCode',
                fontWeight: FontWeight.bold,
              ),
              items: const [
                DropdownMenuItem(value: CipherType.caesar, child: Text("Caesar Cipher")),
                DropdownMenuItem(value: CipherType.vigenere, child: Text("Vigenère Cipher")),
                DropdownMenuItem(value: CipherType.railFence, child: Text("Rail Fence Cipher")),
              ],
              onChanged: (CipherType? newValue) {
                if (newValue != null) {
                  provider.setCipherType(newValue);
                  _keyController.text = provider.keyString; // Update UI to reflect default key
                }
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildModeToggle(BuildContext context) {
    return Consumer<CipherProvider>(
      builder: (context, provider, child) {
        bool showMathToggle = provider.selectedCipher == CipherType.caesar || provider.selectedCipher == CipherType.vigenere;
        
        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      if (!provider.isEncrypting) provider.toggleMode();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: provider.isEncrypting ? AppTheme.neonGreen.withValues(alpha: 0.2) : AppTheme.surfaceDark.withValues(alpha: 0.6),
                        border: Border.all(color: provider.isEncrypting ? AppTheme.neonGreen : Colors.white24),
                        borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), bottomLeft: Radius.circular(12)),
                      ),
                      child: Center(
                        child: Text(
                          'ENCRYPT',
                          style: TextStyle(
                            color: provider.isEncrypting ? AppTheme.neonGreen : Colors.white54,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      if (provider.isEncrypting) provider.toggleMode();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: !provider.isEncrypting ? AppTheme.errorColor.withValues(alpha: 0.2) : AppTheme.surfaceDark.withValues(alpha: 0.6),
                        border: Border.all(color: !provider.isEncrypting ? AppTheme.errorColor : Colors.white24),
                        borderRadius: const BorderRadius.only(topRight: Radius.circular(12), bottomRight: Radius.circular(12)),
                      ),
                      child: Center(
                        child: Text(
                          'DECRYPT',
                          style: TextStyle(
                            color: !provider.isEncrypting ? AppTheme.errorColor : Colors.white54,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (showMathToggle) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        if (provider.isMathematical) provider.toggleMathematicalMode();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: !provider.isMathematical ? AppTheme.neonBlue.withValues(alpha: 0.2) : AppTheme.surfaceDark.withValues(alpha: 0.6),
                          border: Border.all(color: !provider.isMathematical ? AppTheme.neonBlue : Colors.white24),
                          borderRadius: const BorderRadius.only(topLeft: Radius.circular(8), bottomLeft: Radius.circular(8)),
                        ),
                        child: Center(
                          child: Text(
                            'TRADITIONAL',
                            style: TextStyle(
                              color: !provider.isMathematical ? AppTheme.neonBlue : Colors.white54,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        if (!provider.isMathematical) provider.toggleMathematicalMode();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: provider.isMathematical ? AppTheme.neonPurple.withValues(alpha: 0.2) : AppTheme.surfaceDark.withValues(alpha: 0.6),
                          border: Border.all(color: provider.isMathematical ? AppTheme.neonPurple : Colors.white24),
                          borderRadius: const BorderRadius.only(topRight: Radius.circular(8), bottomRight: Radius.circular(8)),
                        ),
                        child: Center(
                          child: Text(
                            'MATHEMATICAL',
                            style: TextStyle(
                              color: provider.isMathematical ? AppTheme.neonPurple : Colors.white54,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ]
          ],
        );
      },
    );
  }

  Widget _buildInputArea(BuildContext context) {
    return TextField(
      controller: _inputController,
      maxLines: 4,
      onChanged: (text) {
        Provider.of<CipherProvider>(context, listen: false).setInputText(text);
      },
      style: const TextStyle(color: Colors.white, fontSize: 16),
      decoration: InputDecoration(
        labelText: 'Input Text',
        suffixIcon: IconButton(
          icon: const Icon(Icons.clear, color: Colors.white54),
          onPressed: () {
            _inputController.clear();
            Provider.of<CipherProvider>(context, listen: false).clear();
          },
        ),
      ),
    );
  }

  Widget _buildKeyArea(BuildContext context) {
    return Consumer<CipherProvider>(
      builder: (context, provider, child) {
        bool isNumberOnly = provider.selectedCipher == CipherType.caesar || provider.selectedCipher == CipherType.railFence;
        
        return TextField(
          controller: _keyController,
          keyboardType: isNumberOnly ? TextInputType.number : TextInputType.text,
          inputFormatters: isNumberOnly ? [FilteringTextInputFormatter.digitsOnly] : [],
          onChanged: (text) {
            provider.setKeyString(text);
          },
          style: const TextStyle(color: AppTheme.neonBlue, fontWeight: FontWeight.bold, fontSize: 18),
          decoration: InputDecoration(
            labelText: provider.selectedCipher == CipherType.railFence ? 'Depth (Rails)' : 'Encryption Key',
            labelStyle: const TextStyle(color: AppTheme.neonBlue),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppTheme.neonBlue),
            ),
            prefixIcon: const Padding(
              padding: EdgeInsets.all(12.0),
              child: FaIcon(FontAwesomeIcons.key, color: AppTheme.neonBlue, size: 16),
            ),
          ),
        );
      },
    );
  }

  Widget _buildOutputArea(BuildContext context) {
    return Consumer<CipherProvider>(
      builder: (context, provider, child) {
        final Color themeColor = provider.isEncrypting ? AppTheme.neonGreen : AppTheme.errorColor;
        
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.surfaceDark.withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: themeColor.withValues(alpha: 0.3)),
            boxShadow: [
              BoxShadow(
                color: themeColor.withValues(alpha: 0.1),
                blurRadius: 15,
                spreadRadius: -2,
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'OUTPUT',
                    style: TextStyle(
                      color: themeColor,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.share, color: Colors.white54, size: 20),
                        tooltip: 'Share QR Code',
                        onPressed: provider.outputText.isNotEmpty ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ShareScreen(textToShare: provider.outputText)),
                          );
                        } : null,
                      ),
                      IconButton(
                        icon: const Icon(Icons.save, color: Colors.white54, size: 20),
                        tooltip: 'Save to History',
                        onPressed: provider.outputText.isNotEmpty ? () async {
                          final item = HistoryItem(
                            date: DateTime.now().toString().split('.')[0],
                            cipherName: provider.selectedCipher.toString().split('.').last.toUpperCase(),
                            mode: provider.isEncrypting ? 'ENCRYPT' : 'DECRYPT',
                            input: provider.inputText,
                            output: provider.outputText,
                            key: provider.keyString,
                          );
                          await HistoryService().saveHistory(item);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: const Text('Saved to Logs'), backgroundColor: themeColor, duration: const Duration(seconds: 1)),
                            );
                          }
                        } : null,
                      ),
                      IconButton(
                        icon: const Icon(Icons.copy, color: Colors.white54, size: 20),
                        tooltip: 'Copy Output',
                        onPressed: provider.outputText.isNotEmpty ? () {
                          Clipboard.setData(ClipboardData(text: provider.outputText));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: const Text('Copied to clipboard'), backgroundColor: themeColor, duration: const Duration(seconds: 1)),
                          );
                        } : null,
                      ),
                    ],
                  )
                ],
              ),
              const SizedBox(height: 10),
              provider.outputText.isEmpty 
              ? const Text(
                  'Waiting for input...',
                  style: TextStyle(color: Colors.white54, fontSize: 18, fontFamily: 'FiraCode'),
                )
              : DigitalScrambleText(
                  text: provider.outputText,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontFamily: 'FiraCode',
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDeveloperArea(BuildContext context, CipherProvider provider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black87.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.neonBlue.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const FaIcon(FontAwesomeIcons.laptopCode, color: AppTheme.neonBlue, size: 16),
              const SizedBox(width: 8),
              const Text(
                'DEV_CONSOLE',
                style: TextStyle(color: AppTheme.neonBlue, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text('Algorithm Formula:', style: TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 4),
          Text(
            provider.formula,
            style: const TextStyle(color: AppTheme.neonPurple, fontSize: 16, fontFamily: 'FiraCode'),
          ),
        ],
      ),
    );
  }

  Widget _buildBruteForceAction(BuildContext context, CipherProvider provider) {
    return ElevatedButton.icon(
      icon: const FaIcon(FontAwesomeIcons.hammer, size: 18),
      label: const Text('BRUTE FORCE ATTACK'),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppTheme.errorColor,
        foregroundColor: Colors.white,
      ),
      onPressed: () {
        _showBruteForceResults(context, provider);
      },
    );
  }

  void _showBruteForceResults(BuildContext context, CipherProvider provider) {
    if (provider.activeEngine is! CaesarCipher) return;
    if (provider.inputText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter ciphertext to run Brute Force.'), backgroundColor: AppTheme.errorColor),
      );
      return;
    }
    
    final results = (provider.activeEngine as CaesarCipher).bruteForce(provider.inputText);
    
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.75,
          decoration: BoxDecoration(
            color: AppTheme.backgroundDark,
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
            border: Border.all(color: AppTheme.errorColor.withValues(alpha: 0.5)),
          ),
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(20.0),
                child: Text(
                  'BRUTE FORCE RESULTS',
                  style: TextStyle(color: AppTheme.errorColor, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  itemCount: results.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceDark,
                        border: Border.all(color: Colors.white12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        results[index],
                        style: const TextStyle(color: Colors.white, fontFamily: 'FiraCode'),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
