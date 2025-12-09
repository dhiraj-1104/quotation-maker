import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:quotation_maker/feature/auth/data/datasources/auth_local_cache.dart';
import 'package:quotation_maker/feature/auth/data/datasources/firebase_auth_remote.dart';
import 'package:quotation_maker/feature/auth/data/mappers/firebase_error_mapper.dart';
import 'package:quotation_maker/feature/auth/domain/entities/user_entity.dart';
import 'package:quotation_maker/feature/auth/domain/failures/auth_failure.dart';
import 'package:quotation_maker/feature/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthRemote remote;
  final AuthLocalCache authCache;
  AuthRepositoryImpl({required this.remote, required this.authCache});

  @override
  Future<UserEntity> logInWithEmail(String email, String password) async {
    try {
      final user = await remote.loginWithEmail(email, password);
      log("User login Successfully : $user");
      await authCache.cacheUser(user);
      log("User cache Successfully : $user");
      return user;
    } on FirebaseAuthException catch (e) {
      final message = mapFirebaseAuthError(e);
      log("Firebase Error : $message");
      throw AuthFailure(message: message);
    } catch (e) {
      log("Error Occurred : ${e.toString()}");
      throw AuthFailure(message: "Something went wrong");
    }
  }

  @override
  Future<UserEntity> registerWithEmail(String email, String password) async {
    try {
      final user = await remote.registerWithEmail(email, password);
      log("User Register Successfully : ${user.email}");
      // await authCache.cacheUser(user);
      // log("User cache Successfully : $user");
      return user;
    } on FirebaseAuthException catch (e) {
      final message = mapFirebaseAuthError(e);
      log("Firebase Error : $message");
      throw AuthFailure(message: message);
    } catch (e) {
      log("Error Occurred : ${e.toString()}");
      throw AuthFailure(message: "Something went wrong");
    }
  }

  @override
  Future<UserEntity?> getCachedUser() async {
    try {
      return authCache.getCacheUser();
    } catch (e) {
      log(e.toString());
      return null;
    }
  }

  @override
  Future<void> logout() async {
    try {
      await remote.logout();
      await authCache.clear();
      log("User log out successfully");
    } on FirebaseAuthException catch (e) {
      log(e.message.toString());
      throw AuthFailure(message: e.toString());
    } catch (e) {
      throw AuthFailure(message: e.toString());
    }
  }

  @override
  Future<void> verifyEmail() async {
    try {
      await remote.verifyEmail();
    } on FirebaseAuthException catch (e) {
      log(e.toString());
      throw AuthFailure(message: e.toString());
    } catch (e) {
      throw AuthFailure(message: e.toString());
    }
  }

  @override
  Future<void> reload() async {
    try {
      await remote.verifyEmail();
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(message: e.toString());
    } catch (e) {
      throw AuthFailure(message: e.toString());
    }
  }

  @override
  Future<void> forgotPassword(String email) async{
    try{
      await remote.forgotPassword(email);
    }on FirebaseAuthException catch(e){
      throw AuthFailure(message: e.toString());
    }catch(e){
      throw AuthFailure(message: e.toString());
    }
  }
}
