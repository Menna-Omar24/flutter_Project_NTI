import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:to_do/features/auth/data/model/user_model.dart';

class AuthRepo {
  Future<Either<String, UserModel>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      // Firebase Auth
      final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Create user model
      UserModel user = UserModel(
        id: credential.user!.uid,
        name: name,
        email: email,
      );

      // Save to Firestore
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.id)
          .set(user.toJson());

      return Right(user);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return Left('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        return Left('The account already exists for that email.');
      }
      return Left(e.message ?? 'FirebaseAuthException');
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, UserModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      var userData = await FirebaseFirestore.instance
          .collection('users')
          .doc(credential.user!.uid)
          .get();

      UserModel user = UserModel.fromJson(userData.data()!);

      return Right(user);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return Left('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        return Left('Wrong password provided for that user.');
      } else {
        return Left(e.message ?? 'FirebaseAuthException');
      }
    } catch (e) {
      return Left(e.toString());
    }
  }
}
