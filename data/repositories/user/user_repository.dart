
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:my_store/data/repositories/authentication/authentication_repository.dart';

import '../../../features/authentication/models/user_model.dart';

class UserRepository extends GetxController {
  static UserRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> saveUserRecord(UserModel user) async {
    try {
      await _db.collection("Users").doc(user.id).set(user.toJson());
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }


  Future<UserModel> fetchUserDetails() async {
    try {

      final documentSnapshot = await _db.collection("Users").doc(AuthenticationRepository.instance.authUser?.uid).get();

      if(documentSnapshot.exists){
        return UserModel.fromSnapshot(documentSnapshot);

      }else{
        return UserModel.empty();
      }

    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }


  Future<void> updateUserDetails(UserModel updatedUser) async{

    try{

      await _db.collection("Users").doc(updatedUser.id).update(updatedUser.toJson());

    }catch(e){
      throw 'Something went wrong. Please try again';
    }
  }

  Future<void> updateSingleField(Map<String, dynamic> json) async{

    try{

      await _db.collection("Users").doc(AuthenticationRepository.instance.authUser?.uid).update(json);

    }catch(e){
      throw 'Something went wrong. Please try again';
    }
  }


  Future<void> removeUserRecord(String userId) async{

    try{

      await _db.collection("Users").doc(userId).delete();

    }catch(e){
      throw 'Something went wrong. Please try again';
    }
  }

  Future<String> uploadImage(String path , XFile image) async{

    try{

      final ref = FirebaseStorage.instance.ref(path).child(image.name);
      await ref.putFile(File(image.path));
      final url = await ref.getDownloadURL();
      return url;

    }catch(e){
      throw 'Something went wrong. Please try again';
    }
  }




}
