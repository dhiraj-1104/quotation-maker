import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:quotation_maker/feature/auth/data/models/user_model.dart';

class FirebaseAuthRemote {
  final FirebaseAuth auth;
  FirebaseAuthRemote({required this.auth});

  Future<UserModel> loginWithEmail(String email, String password) async {
    try {
      final userCredential = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = userCredential.user!;

      log("User Successfully Login: $user");

      return UserModel(
        uid: user.uid,
        email: user.email,
        isEmailVerified: user.emailVerified,
      );
    } on FirebaseAuthException catch (e) {
      log("Firebase error : ${e.toString()}");
      rethrow;
    } catch (e) {
      log("Error Occurred : {${e.toString()}");
      rethrow;
    }
  }

  Future<UserModel> registerWithEmail(String email, String password) async {
    try {
      final userCredential = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = userCredential.user!;
      log("User Successfully Register : $user");
      return UserModel(
        uid: user.uid,
        email: user.email,
        isEmailVerified: user.emailVerified,
      );
    } on FirebaseAuthException catch (e) {
      log("Firebase Error: ${e.toString()}");
      rethrow;
    } catch (e) {
      log("Error : ${e.toString()}");
      rethrow;
    }
  }

  Future<void> forgotPassword(String email) async{
    try{
      await auth.sendPasswordResetEmail(email: email);
      log("Password Link Send Successfully");
    }on FirebaseAuthException catch(e){
      log("Firebase Error : ${e.toString()}");
      rethrow;
    }catch(e){
      log("Error : ${e.toString()}");
      rethrow;
    }
  }

  Future<void> verifyEmail() async {
    try {
      await auth.currentUser!.sendEmailVerification();
      log("Link Send Successfully to email ${auth.currentUser!.email} and ${auth.currentUser!.emailVerified}");
    } on FirebaseAuthException catch (e) {
      log("Firebase Error: ${e.toString()}");
      rethrow;
    } catch (e) {
      log("Error : ${e.toString()}");
      rethrow;
    }
  }

  Future<void> reload() async {
    try {
      await auth.currentUser!.reload();
    } on FirebaseAuthException catch (e) {
      log("Firebase Error: ${e.toString()}");
      rethrow;
    } catch (e) {
      log("Error : ${e.toString()}");
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      await auth.signOut();
    } on FirebaseAuthException catch (e) {
      log("Firebase Error: ${e.toString()}");
      rethrow;
    } catch (e) {
      log("Error : ${e.toString()}");
      rethrow;
    }

  }
}
