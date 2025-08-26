import 'package:docdoc_app/core/util/app_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract class FlutterSecureStorageService {
  static late FlutterSecureStorage storage;

  static void init() {
    storage = const FlutterSecureStorage();
  }

  static Future<void> cahsingData({
    required String key,
    required String value,
  }) async {
    await storage.write(key: key, value: value);
  }

  static Future<String?> readData({required String key}) async {
    return await storage.read(key: key);
  }

  static Future<void> deletData({required String key}) async {
    await storage.delete(key: key);
  }
}

abstract class LocalUserData {
  static String? token;
  static String? userName;
  static ValueNotifier<String> userNameNotifier = ValueNotifier("");

  static Future<void> deletData() async {
    await FlutterSecureStorageService.deletData(key: AppConst.token);
    await FlutterSecureStorageService.deletData(key: AppConst.userName);
  }

  static Future<void> getData() async {
    token = await FlutterSecureStorageService.readData(key: AppConst.token);
    userName = await FlutterSecureStorageService.readData(
      key: AppConst.userName,
    );
    userNameNotifier.value = userName ?? "null";
  }

  static Future<void> cahsingData({
    required String token,
    required String userName,
  }) async {
    await FlutterSecureStorageService.cahsingData(
      key: AppConst.token,
      value: token,
    );
    await FlutterSecureStorageService.cahsingData(
      key: AppConst.userName,
      value: userName,
    );
  }

  // static String get userName => userNameNotifier.value;
}
