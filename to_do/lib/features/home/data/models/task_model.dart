import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel {
  final String id;
  final String? title;
  final String? description;
  final String? group;        // Personal | Home | Work
  final bool isDone;
  final Timestamp? createdAt;

  TaskModel({
    required this.id,
    this.title,
    this.description,
    this.group,
    this.isDone = false,
    this.createdAt,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json, {String id = ''}) {
    return TaskModel(
      id: id,
      title: json['title'] as String?,
      description: json['description'] as String?,
      group: json['group'] as String?,
      isDone: (json['isDone'] as bool?) ?? false,
      createdAt: json['createdAt'] as Timestamp?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'group': group,
      'isDone': isDone,
      'createdAt': createdAt ?? FieldValue.serverTimestamp(),
    };
  }
}
