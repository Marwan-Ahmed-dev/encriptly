

abstract class CipherEngine {
  String encrypt(String plainText, dynamic key, {bool isMathematical = false});
  String decrypt(String cipherText, dynamic key, {bool isMathematical = false});
}

class CaesarCipher implements CipherEngine {
  @override
  String encrypt(String plainText, dynamic key, {bool isMathematical = false}) {
    int shift = int.tryParse(key.toString()) ?? 0;
    return _process(plainText, shift, isMathematical: isMathematical);
  }

  @override
  String decrypt(String cipherText, dynamic key, {bool isMathematical = false}) {
    int shift = int.tryParse(key.toString()) ?? 0;
    return _process(cipherText, -shift, isMathematical: isMathematical);
  }

  String _process(String text, int shift, {bool isMathematical = false}) {
    StringBuffer result = StringBuffer();
    // For mathematical mode, strictly use Uppercase and remove punctuation
    String cleanText = isMathematical ? text.toUpperCase().replaceAll(RegExp(r'[^A-Z]'), '') : text;

    for (int i = 0; i < cleanText.length; i++) {
      int charCode = cleanText.codeUnitAt(i);
      if (charCode >= 65 && charCode <= 90) { // Uppercase
        int ptChar = charCode - 65;
        int shifted = (ptChar + shift) % 26;
        if (shifted < 0) shifted += 26;
        
        if (isMathematical) {
          result.write('${shifted.toString().padLeft(2, '0')} (${String.fromCharCode(shifted + 65)})  ');
        } else {
          result.writeCharCode(shifted + 65);
        }
      } else if (charCode >= 97 && charCode <= 122 && !isMathematical) { // Lowercase
        int ptChar = charCode - 97;
        int shifted = (ptChar + shift) % 26;
        if (shifted < 0) shifted += 26;
        result.writeCharCode(shifted + 97);
      } else if (!isMathematical) {
        result.writeCharCode(charCode);
      }
    }
    return result.toString().trim();
  }

  // E(x) = (x + k) mod 26
  String getEncryptionFormula() => "E(x) = (x + k) mod 26";
  String getDecryptionFormula() => "D(x) = (x - k) mod 26";

  List<String> bruteForce(String cipherText) {
    List<String> results = [];
    for (int i = 1; i < 26; i++) {
      results.add("Shift +$i: ${_process(cipherText, -i, isMathematical: false)}");
    }
    return results;
  }
}

class VigenereCipher implements CipherEngine {
  @override
  String encrypt(String plainText, dynamic key, {bool isMathematical = false}) {
    String k = key.toString().toUpperCase();
    if (k.isEmpty) return plainText;
    return _process(plainText, k, true, isMathematical: isMathematical);
  }

  @override
  String decrypt(String cipherText, dynamic key, {bool isMathematical = false}) {
    String k = key.toString().toUpperCase();
    if (k.isEmpty) return cipherText;
    return _process(cipherText, k, false, isMathematical: isMathematical);
  }

  String _process(String text, String key, bool encrypt, {bool isMathematical = false}) {
    StringBuffer result = StringBuffer();
    // For mathematical mode, strictly use Uppercase and remove punctuation
    String cleanText = isMathematical ? text.toUpperCase().replaceAll(RegExp(r'[^A-Z]'), '') : text;
    int keyIndex = 0;
    
    for (int i = 0; i < cleanText.length; i++) {
      int charCode = cleanText.codeUnitAt(i);
      bool isUpper = charCode >= 65 && charCode <= 90;
      bool isLower = charCode >= 97 && charCode <= 122;

      if (isUpper || (isLower && !isMathematical)) {
        int base = isUpper ? 65 : 97;
        int ptChar = charCode - base;
        int shift = key.codeUnitAt(keyIndex % key.length) - 65;
        
        int processed;
        if (encrypt) {
          processed = (ptChar + shift) % 26;
        } else {
          processed = (ptChar - shift + 26) % 26;
        }

        if (isMathematical) {
          result.write('${processed.toString().padLeft(2, '0')} (${String.fromCharCode(processed + base)})  ');
        } else {
          result.writeCharCode(processed + base);
        }
        
        keyIndex++;
      } else if (!isMathematical) {
        result.writeCharCode(charCode);
      }
    }
    return result.toString().trim();
  }

  String getEncryptionFormula() => "C_i = (P_i + K_i) mod 26";
  String getDecryptionFormula() => "P_i = (C_i - K_i + 26) mod 26";
}


class RailFenceCipher implements CipherEngine {
  @override
  String encrypt(String plainText, dynamic key, {bool isMathematical = false}) {
    int depth = int.tryParse(key.toString()) ?? 2;
    if (depth <= 1 || plainText.isEmpty) return plainText;

    List<List<String>> rail = List.generate(depth, (_) => []);
    bool dirDown = false;
    int row = 0;

    for (int i = 0; i < plainText.length; i++) {
      if (row == 0 || row == depth - 1) dirDown = !dirDown;
      rail[row].add(plainText[i]);
      dirDown ? row++ : row--;
    }

    String result = '';
    for (var r in rail) {
      result += r.join('');
    }
    return result;
  }

  @override
  String decrypt(String cipherText, dynamic key, {bool isMathematical = false}) {
    int depth = int.tryParse(key.toString()) ?? 2;
    if (depth <= 1 || cipherText.isEmpty) return cipherText;

    // Create matrix to mark the places with '*'
    List<List<String?>> rail = List.generate(depth, (_) => List.generate(cipherText.length, (_) => null));
    bool dirDown = false;
    int row = 0, col = 0;

    for (int i = 0; i < cipherText.length; i++) {
      if (row == 0 || row == depth - 1) dirDown = !dirDown;
      rail[row][col++] = '*';
      dirDown ? row++ : row--;
    }

    // Replace '*' with actual characters
    int index = 0;
    for (int r = 0; r < depth; r++) {
      for (int c = 0; c < cipherText.length; c++) {
        if (rail[r][c] == '*') {
          rail[r][c] = cipherText[index++];
        }
      }
    }

    // Read the matrix in zig-zag
    StringBuffer result = StringBuffer();
    row = 0;
    col = 0;
    dirDown = false;
    for (int i = 0; i < cipherText.length; i++) {
      if (row == 0 || row == depth - 1) dirDown = !dirDown;
      result.write(rail[row][col++]);
      dirDown ? row++ : row--;
    }

    return result.toString();
  }
}
