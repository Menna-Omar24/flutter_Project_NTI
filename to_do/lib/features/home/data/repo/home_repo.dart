import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:to_do/features/home/data/models/task_model.dart';
import 'package:to_do/features/auth/data/model/user_model.dart'; // عدّلي المسار حسب مشروعك

class HomeRepo {
  Future<Either<String, UserModel>> getUser() async {
    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final userData =
      await FirebaseFirestore.instance.collection('users').doc(uid).get();
      final user = UserModel.fromJson(userData.data()!);
      return Right(user);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<TaskModel>>> getTasks() async {
    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final response = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('tasks')
          .orderBy('createdAt', descending: true)
          .get();

      final tasks = response.docs
          .map((doc) => TaskModel.fromJson(doc.data(), id: doc.id))
          .toList();

      return Right(tasks);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
