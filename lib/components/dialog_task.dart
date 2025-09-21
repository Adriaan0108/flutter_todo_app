import 'package:flutter/material.dart';
import 'package:flutter_todo_app/components/custom_button.dart';

class DialogTask extends StatelessWidget {
  final void Function(String taskName) onSave;
  final VoidCallback onCancel;
  final String? initialTaskName; // optional for editing

  DialogTask({
    super.key,
    this.initialTaskName,
    required this.onSave,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(text: initialTaskName);

    return AlertDialog(
      backgroundColor: Colors.orange,
      content: Container(
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(hintText: "Add a new item"),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CustomButton(
                  text: "Save",
                  onPressed: () {
                    onSave(controller.text); // pass text back
                  },
                ),
                const SizedBox(width: 4),
                CustomButton(
                  text: "Cancel",
                  onPressed: onCancel,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
