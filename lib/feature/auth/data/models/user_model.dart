import 'package:quotation_maker/feature/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity{
  UserModel({required super.uid,required super.email, required super.isEmailVerified});

  factory UserModel.fromMap(Map<String,dynamic> map){
    return UserModel(uid: map['uid'].toString(), email: map['email'].toString(),isEmailVerified: map['emailVerified']);
  }

  Map<String,dynamic> toMap(){
    return {
      "uid" : uid,
      "email" : email,
      "emailVerified" : isEmailVerified
    };
  }
}