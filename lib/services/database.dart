import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edu_pick/domain/models/user_model.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';

class Database extends GetxService {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  Future<void> createUser(UserModel user) async {
    try {
      user.createdAt = FieldValue.serverTimestamp();
      await db.collection('USERS').doc(user.id).set(user.toJson());
    } catch (e) {
      print('Error creating user to DB');
    }
  }

  Future<void> createService(UserModel service) async {
    try {
      service.createdAt = FieldValue.serverTimestamp();
      await db.collection('SERVICES').doc(service.id).set(service.toJson());
    } catch (e) {
      print('Error creating service to DB');
    }
  }

  Future<UserModel> getUser(String userId) async {
    UserModel user = UserModel.fromJson({});
    try {
      await db.collection('USERS').doc(userId).get().then((snapshot) {
        if (snapshot.exists) {
          user = UserModel.fromJson(snapshot.data()!);
        }
      });
    } catch (e) {
      print(e);
    }
    return user;
  }
}
