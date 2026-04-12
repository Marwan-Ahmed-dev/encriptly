import 'package:flutter/material.dart';
import '../services/cipher_service.dart';

enum CipherType { caesar, vigenere, railFence }

class CipherProvider with ChangeNotifier {
  CipherType _selectedCipher = CipherType.caesar;
  String _inputText = '';
  String _keyString = '3'; // Default key
  bool _isEncrypting = true;
  bool _isMathematical = false; // Math vs Traditional mode
  bool _showDeveloperMode = false;
  List<String> _bruteForceResults = [];

  final Map<CipherType, CipherEngine> _engines = {
    CipherType.caesar: CaesarCipher(),
    CipherType.vigenere: VigenereCipher(),
    CipherType.railFence: RailFenceCipher(),
  };

  // Getters
  CipherType get selectedCipher => _selectedCipher;
  String get inputText => _inputText;
  String get keyString => _keyString;
  bool get isEncrypting => _isEncrypting;
  bool get isMathematical => _isMathematical;
  bool get showDeveloperMode => _showDeveloperMode;
  List<String> get bruteForceResults => _bruteForceResults;

  CipherEngine get activeEngine => _engines[_selectedCipher]!;

  String get outputText {
    if (_inputText.isEmpty) return '';
    try {
      if (_isEncrypting) {
        return activeEngine.encrypt(_inputText, _keyString, isMathematical: _isMathematical);
      } else {
        return activeEngine.decrypt(_inputText, _keyString, isMathematical: _isMathematical);
      }
    } catch (e) {
      return 'Error processing cipher: $e';
    }
  }

  String get formula {
    if (activeEngine is CaesarCipher) {
      return _isEncrypting ? (activeEngine as CaesarCipher).getEncryptionFormula() : (activeEngine as CaesarCipher).getDecryptionFormula();
    } else if (activeEngine is VigenereCipher) {
      return _isEncrypting ? (activeEngine as VigenereCipher).getEncryptionFormula() : (activeEngine as VigenereCipher).getDecryptionFormula();
    }
    return 'Formula not available for this cipher.';
  }

  // Setters
  void setCipherType(CipherType type) {
    _selectedCipher = type;
    _bruteForceResults = []; // clear previous brute force
    // Set appropriate default keys
    if (type == CipherType.caesar || type == CipherType.railFence) {
      _keyString = '3';
    } else if (type == CipherType.vigenere) {
      _keyString = 'KEY';
    }
    notifyListeners();
  }

  void setInputText(String text) {
    _inputText = text;
    _bruteForceResults = []; // clear brute force when text changes
    notifyListeners();
  }

  void setKeyString(String key) {
    _keyString = key;
    _bruteForceResults = []; // clear brute force when key changes
    notifyListeners();
  }

  void toggleMode() {
    _isEncrypting = !_isEncrypting;
    notifyListeners();
  }

  void toggleMathematicalMode() {
    _isMathematical = !_isMathematical;
    notifyListeners();
  }

  void toggleDeveloperMode() {
    _showDeveloperMode = !_showDeveloperMode;
    notifyListeners();
  }

  void runBruteForce() {
    if (activeEngine is CaesarCipher && _inputText.isNotEmpty) {
      _bruteForceResults = (activeEngine as CaesarCipher).bruteForce(_inputText);
      notifyListeners();
    }
  }

  void clearBruteForce() {
    _bruteForceResults = [];
    notifyListeners();
  }

  void clear() {
    _inputText = '';
    _bruteForceResults = [];
    notifyListeners();
  }
}
