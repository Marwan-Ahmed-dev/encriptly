import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme.dart';
import '../../services/cipher_service.dart';
import '../widgets/matrix_background.dart';

class ChainStage {
  final String id;
  String cipherType;
  String key;
  bool isEncrypting;
  String output;

  ChainStage({
    String? id,
    this.cipherType = 'Caesar',
    this.key = '3',
    this.isEncrypting = true,
    this.output = '',
  }) : id = id ?? DateTime.now().microsecondsSinceEpoch.toString();
}

class PlaygroundScreen extends StatefulWidget {
  const PlaygroundScreen({super.key});

  @override
  State<PlaygroundScreen> createState() => _PlaygroundScreenState();
}

class _PlaygroundScreenState extends State<PlaygroundScreen> {
  final TextEditingController _initialInputController = TextEditingController();
  List<ChainStage> _stages = [ChainStage()];

  void _calculateChain() {
    String baseText = _initialInputController.text;
    
    for (var stage in _stages) {
      if (baseText.isEmpty) {
        stage.output = '';
        continue;
      }
      
      CipherEngine engine;
      if (stage.cipherType == 'Caesar') {
        engine = CaesarCipher();
      } else if (stage.cipherType == 'Vigenère') {
        engine = VigenereCipher();
      } else {
        engine = RailFenceCipher();
      }

      try {
        if (stage.isEncrypting) {
          stage.output = engine.encrypt(baseText, stage.key);
        } else {
          stage.output = engine.decrypt(baseText, stage.key);
        }
      } catch (e) {
        stage.output = 'Error';
      }
    }
    setState(() {});
  }

  void _addStage() {
    setState(() {
      _stages.add(ChainStage());
      _calculateChain();
    });
  }

  void _removeStage(int index) {
    setState(() {
      _stages.removeAt(index);
      _calculateChain();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CIPHER_PLAYGROUND'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: AppTheme.neonBlue),
            tooltip: 'Add Stage',
            onPressed: _addStage,
          )
        ],
      ),
      body: MatrixBackground(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: TextField(
                controller: _initialInputController,
                maxLines: 2,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Initial Input Source',
                  fillColor: AppTheme.surfaceDark.withOpacity(0.8),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onChanged: (_) => _calculateChain(),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _stages.length,
                itemBuilder: (context, index) {
                  return StageCardWidget(
                    key: ValueKey(_stages[index].id),
                    index: index,
                    stage: _stages[index],
                    isRemovable: _stages.length > 1,
                    onRemove: () => _removeStage(index),
                    onChange: () {
                      setState(() {
                         _calculateChain();
                      });
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StageCardWidget extends StatelessWidget {
  final int index;
  final ChainStage stage;
  final bool isRemovable;
  final VoidCallback onRemove;
  final VoidCallback onChange;

  const StageCardWidget({
    super.key,
    required this.index,
    required this.stage,
    required this.isRemovable,
    required this.onRemove,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark.withOpacity(0.9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.neonPurple.withOpacity(0.5)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppTheme.neonPurple.withOpacity(0.2),
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('STAGE ${index + 1}', style: const TextStyle(color: AppTheme.neonPurple, fontWeight: FontWeight.bold)),
                if (isRemovable)
                  IconButton(
                    icon: const Icon(Icons.close, color: AppTheme.errorColor, size: 18),
                    onPressed: onRemove,
                  )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: stage.cipherType,
                          dropdownColor: AppTheme.surfaceDark,
                          isExpanded: true,
                          style: const TextStyle(color: Colors.white, fontFamily: 'FiraCode'),
                          items: ['Caesar', 'Vigenère', 'Rail Fence'].map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          onChanged: (val) {
                            if (val != null) {
                              stage.cipherType = val;
                              onChange();
                            }
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 1,
                      child: GestureDetector(
                        onTap: () {
                          stage.isEncrypting = !stage.isEncrypting;
                          onChange();
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: stage.isEncrypting ? AppTheme.neonGreen.withOpacity(0.2) : AppTheme.errorColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: stage.isEncrypting ? AppTheme.neonGreen : AppTheme.errorColor),
                          ),
                          child: Center(
                            child: Text(
                              stage.isEncrypting ? 'ENC' : 'DEC',
                              style: TextStyle(
                                color: stage.isEncrypting ? AppTheme.neonGreen : AppTheme.errorColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextFormField(
                  key: ValueKey('${stage.id}_keyField'),
                  initialValue: stage.key,
                  keyboardType: stage.cipherType == 'Vigenère' ? TextInputType.text : TextInputType.number,
                  style: const TextStyle(color: AppTheme.neonBlue),
                  decoration: const InputDecoration(labelText: 'Key'),
                  onChanged: (val) {
                    stage.key = val;
                    onChange();
                  },
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black45,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Result:', style: TextStyle(color: Colors.white54, fontSize: 12)),
                          if (stage.output.isNotEmpty)
                            GestureDetector(
                              onTap: () {
                                Clipboard.setData(ClipboardData(text: stage.output));
                                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Copied'), duration: Duration(seconds: 1)));
                              },
                              child: const Icon(Icons.copy, size: 16, color: Colors.white54),
                            )
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(stage.output.isEmpty ? '...' : stage.output, style: const TextStyle(color: AppTheme.neonPurple, fontFamily: 'FiraCode', fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
