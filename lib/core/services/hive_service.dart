import 'package:flutter_starter_kit/features/auth/data/models/user_model.dart';
import 'package:flutter_starter_kit/hive_registrar.g.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

class HiveService {
  static final HiveService _instance = HiveService._internal();

  factory HiveService() {
    return _instance;
  }

  HiveService._internal();

  static const String userBoxName = 'users';

  /// initial Hive
  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapters();

    if (!Hive.isBoxOpen(userBoxName)) {
      await Hive.openBox<UserModel>(userBoxName);
    }
  }

  // Box getters
  Box<UserModel> get userBox => Hive.box<UserModel>(userBoxName);

  // User operations
  Future<void> addUser(UserModel user) async {
    await userBox.put(user.id, user);
  }

  Future<void> deleteUser(String id) async {
    await userBox.delete(id);
  }

  Future<UserModel?> getUserById(String id) async {
    return userBox.get(id);
  }

  List<UserModel> getAllUsers() {
    return userBox.values.toList();
  }

  // clear all hive data
  Future<void> clearAll() async {
    await userBox.clear();
  }

  // close Hive
  Future<void> closeAllBoxes() async {
    await Hive.close();
  }
}
