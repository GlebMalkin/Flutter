import 'package:flutter/material.dart';
class GearFormScreen extends StatefulWidget {
  final ValueChanged<String> onSave;
  final VoidCallback onCancel;
  const GearFormScreen({
    super.key,
    required this.onSave,
    required this.onCancel,
  });
  @override
  State<GearFormScreen> createState() => _GearFormScreenState();
}
class _GearFormScreenState extends State<GearFormScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  void _submit() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;
    widget.onSave(title);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Добавить снаряжение'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Название снаряжения',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Описание',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Добавить'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton(
                    onPressed: widget.onCancel,
                    child: const Text('Отмена'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}