import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'task_provider.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = context.watch<TaskProvider>().tasks;
    final totalCount = tasks.length;
    final doneCount = tasks.where((t) => t.isDone).length;
    final pendingCount = totalCount - doneCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ملخص المهام'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: ListTile(
                title: const Text('إجمالي المهام'),
                trailing: Text('$totalCount'),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                title: const Text('المهام المكتملة'),
                trailing: Text('$doneCount'),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                title: const Text('المهام المتبقية'),
                trailing: Text('$pendingCount'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}