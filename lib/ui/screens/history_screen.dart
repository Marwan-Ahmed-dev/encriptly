import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../services/history_service.dart';
import '../widgets/matrix_background.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final HistoryService _historyService = HistoryService();
  List<HistoryItem> _history = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final history = await _historyService.getHistory();
    setState(() {
      _history = history;
      _isLoading = false;
    });
  }

  Future<void> _clearHistory() async {
    await _historyService.clearHistory();
    _loadHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OPERATION_LOGS'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever, color: AppTheme.errorColor),
            onPressed: () => _clearHistory(),
            tooltip: 'Clear History',
          ),
        ],
      ),
      body: MatrixBackground(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator(color: AppTheme.neonGreen))
            : _history.isEmpty
                ? const Center(
                    child: Text(
                    'NO_RECORDS_FOUND',
                    style: TextStyle(color: Colors.white54, fontSize: 18),
                  ))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _history.length,
                    itemBuilder: (context, index) {
                      final item = _history[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceDark.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppTheme.neonBlue.withOpacity(0.3)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  item.cipherName,
                                  style: const TextStyle(
                                    color: AppTheme.neonBlue,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  item.date,
                                  style: const TextStyle(
                                    color: Colors.white54,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const Divider(color: Colors.white24),
                            Text(
                              'Mode: ${item.mode} | Key: ${item.key}',
                              style: const TextStyle(color: AppTheme.neonGreen, fontSize: 12),
                            ),
                            const SizedBox(height: 8),
                            const Text('Input:', style: TextStyle(color: Colors.white54, fontSize: 12)),
                            Text(item.input, style: const TextStyle(color: Colors.white)),
                            const SizedBox(height: 8),
                            const Text('Output:', style: TextStyle(color: Colors.white54, fontSize: 12)),
                            Text(item.output, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
