import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/app_string.dart';
import '../../../core/utils/app_route.dart';
import '../../../core/widget/default_app_bar.dart';
import '../../home/view/home_view.dart';

class EditTask extends StatefulWidget {
  static String id = AppRoute.editTask;

  const EditTask({super.key});

  @override
  State<EditTask> createState() => _EditTaskState();
}

class _EditTaskState extends State<EditTask> {
  late Map<String, dynamic> task;
  late String docId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args =
    ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    task = args["task"];
    docId = args["docId"];
    _openEditDialog(context);
  }

  void _openEditDialog(BuildContext context) {
    final titleController = TextEditingController(text: task["title"]);
    final descController =
    TextEditingController(text: task["description"] ?? "");

    WidgetsBinding.instance.addPostFrameCallback((_) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Edit Task"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "Title"),
              ),
              TextField(
                controller: descController,
                decoration: const InputDecoration(labelText: "Description"),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                await FirebaseFirestore.instance
                    .collection("tasks")
                    .doc(docId)
                    .update({
                  "title": titleController.text,
                  "description": descController.text,
                });
                Navigator.pop(context);
                Navigator.pop(context, true);
              },
              child: const Text("Save"),
            ),
          ],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: DefaultAppBar(
          title: AppString.editTask,
          onTap: () {
            Navigator.pushNamed(context, HomeView.id);
          },
        ),
      ),
      body: const SizedBox.shrink(),
    );
  }
}
