import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:to_do/features/today_task/view/widget/custom_card.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_string.dart';
import '../../../core/widget/custom_floating_button.dart';
import '../../../core/widget/dialog_filter.dart';
import '../../home/view/home_view.dart';
import '../../home/widget/custom_row_text.dart';
import '../../../core/widget/default_app_bar.dart';
import '../../profile/widget/custom_text_form_field.dart';
import '../../../core/utils/app_route.dart';


class TodayTask extends StatefulWidget {
  static String id = AppRoute.todayTask;

  const TodayTask({super.key});

  @override
  State<TodayTask> createState() => _TodayTaskState();
}

class _TodayTaskState extends State<TodayTask> {
  List<Map<String, dynamic>> allTasks = [];
  List<Map<String, dynamic>> filteredTasks = [];
  String searchQuery = "";
  String selectedCategory = "All";
  String selectedStatus = "All";
  DateTime? selectedDate;

  @override
  void initState() {
    super.initState();
    fetchTasks();
  }

  Future<void> fetchTasks() async {
    final snapshot = await FirebaseFirestore.instance.collection("tasks").get();
    final tasks = snapshot.docs.map((e) {
      final data = e.data();
      data["id"] = e.id;
      return data;
    }).toList();

    setState(() {
      allTasks = tasks;
      filteredTasks = tasks;
    });
  }

  void applyFilters() {
    setState(() {
      filteredTasks = allTasks.where((task) {
        final matchesSearch =
        task["title"].toString().toLowerCase().contains(searchQuery.toLowerCase());

        final matchesCategory =
            selectedCategory == "All" || task["group"]?.toString() == selectedCategory;

        final taskStatus = getStatus(task);
        final matchesStatus = selectedStatus == "All" || taskStatus == selectedStatus;

        final matchesDate = selectedDate == null ||
            (task["date"] != null &&
                DateTime.tryParse(task["date"])!.year == selectedDate!.year &&
                DateTime.tryParse(task["date"])!.month == selectedDate!.month &&
                DateTime.tryParse(task["date"])!.day == selectedDate!.day &&
                DateTime.tryParse(task["date"])!.hour == selectedDate!.hour &&
                DateTime.tryParse(task["date"])!.minute == selectedDate!.minute);

        return matchesSearch && matchesCategory && matchesStatus && matchesDate;
      }).toList();
    });
  }

  void openFilterDialog() async {
    final result = await showDialog(
      context: context,
      builder: (_) => Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: DialogFilter(
          initialCategory: selectedCategory,
          initialStatus: selectedStatus,
          initialDate: selectedDate,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        selectedCategory = result["category"];
        selectedStatus = result["status"];
        selectedDate = result["date"];
      });
      applyFilters();
    }
  }

  String getStatus(Map<String, dynamic> task) {
    if (task["isDone"] == true) return "Done";

    if (task["date"] != null) {
      DateTime? taskDate = DateTime.tryParse(task["date"]);
      if (taskDate != null) {
        final now = DateTime.now();
        if (taskDate.isBefore(DateTime(now.year, now.month, now.day, now.hour, now.minute))) {
          return "Missed";
        }
      }
    }
    return "In Progress";
  }

  String getCategoryIcon(String? category) {
    switch (category) {
      case "Home":
        return AppAssets.homeBabyBink;
      case "Personal":
        return AppAssets.profilePrimaryLight;
      case "Work":
        return AppAssets.bagX;
      default:
        return AppAssets.flag;
    }
  }

  Color getCategoryBgColor(String? category) {
    switch (category) {
      case "Home":
        return AppColors.bink;
      case "Personal":
        return AppColors.primary;
      case "Work":
        return Colors.black;
      default:
        return AppColors.primaryLight;
    }
  }

  void _editTask(BuildContext context, String taskId, Map<String, dynamic> task) {
    final titleController = TextEditingController(text: task["title"]);
    final descController = TextEditingController(text: task["description"] ?? "");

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
                  .doc(taskId)
                  .update({
                "title": titleController.text,
                "description": descController.text,
              });
              Navigator.pop(context);
              fetchTasks();
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: CustomFloatingButton(
        onPressed: openFilterDialog,
        icon: AppAssets.filter,
      ),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: DefaultAppBar(
          title: AppString.tasks,
          onTap: () {
            Navigator.pushNamed(context, HomeView.id);
          },
        ),
      ),
      body: ListView(
        children: [
          Column(
            children: [
              CustomTextField(
                hintText: AppString.search,
                suffixIcon: AppAssets.search,
                onChanged: (value) {
                  searchQuery = value;
                  applyFilters();
                },
              ),
              Padding(
                padding: REdgeInsets.symmetric(horizontal: 22),
                child: Column(
                  children: [
                    CustomRowText(
                      title: AppString.result,
                      num: filteredTasks.length,
                    ),
                    ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: filteredTasks.length,
                      itemBuilder: (context, index) {
                        final task = filteredTasks[index];
                        final status = getStatus(task);

                        return Slidable(
                          key: Key(task["id"]),
                          startActionPane: ActionPane(
                            motion: const DrawerMotion(),
                            children: [
                              SlidableAction(
                                onPressed: (_) async {
                                  await FirebaseFirestore.instance
                                      .collection("tasks")
                                      .doc(task["id"])
                                      .update({"isDone": true});
                                  fetchTasks();
                                },
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                                icon: Icons.done,
                                label: 'Done',
                              ),
                              SlidableAction(
                                onPressed: (_) {
                                  _editTask(context, task["id"], task);
                                },
                                backgroundColor: Colors.blue,
                                foregroundColor: Colors.white,
                                icon: Icons.edit,
                                label: 'Edit',
                              ),
                            ],
                          ),
                          endActionPane: ActionPane(
                            motion: const DrawerMotion(),
                            children: [
                              SlidableAction(
                                onPressed: (_) async {
                                  await FirebaseFirestore.instance
                                      .collection("tasks")
                                      .doc(task["id"])
                                      .delete();
                                  fetchTasks();
                                },
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                                icon: Icons.delete,
                                label: 'Delete',
                              ),
                            ],
                          ),
                          child: CustomCard(
                            title: task["title"] ?? "",
                            icon: getCategoryIcon(task["group"]),
                            bgIcon: getCategoryBgColor(task["group"]),
                            bgTextColor: status == "Done"
                                ? AppColors.primary
                                : status == "Missed"
                                ? Colors.red
                                : AppColors.primaryLight,
                            textIcon: status,
                            textColor: status == "Done" ? AppColors.white : AppColors.black,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
