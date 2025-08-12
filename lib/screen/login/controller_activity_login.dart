import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';
import 'package:team_4/screen/commons/my_snackbar.dart';
import '../../services/service.db.dart';

class ControllerActivityLogin extends GetxController {
  late TextEditingController textEditingControllerEmail;
  late TextEditingController textEditingControllerPass;

  late Database _db;
  var loginList = [].obs;

  @override
  void onInit() {
    textEditingControllerEmail = TextEditingController(text: 'admin');
    textEditingControllerPass = TextEditingController(text: '@dmin@48' );
    initDb(); // initialize DB at startup
    super.onInit();
  }

  Future<void> initDb() async {
    _db = await ServiceDb().createDbObject();
    fetchLoginData();
  }

  // void LoginUser() async {
  //   String strEmail = textEditingControllerEmail.text.trim();
  //   String strPass = textEditingControllerPass.text.trim();
  //
  //   if (strEmail.isEmpty) {
  //     MySnackBar.errorSnack("Error", "Write A Valid Email");
  //     return;
  //   } else if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(strEmail)) {
  //     MySnackBar.errorSnack("Error", "Enter a valid Email");
  //     return;
  //   }
  //
  //   if (strPass.isEmpty) {
  //     MySnackBar.errorSnack("Error", "Check Again Your Password");
  //     return;
  //   } else if (!RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d.*\d)(?=.*[!@#\$%^&*(),.?":{}|<>]).{8,}$').hasMatch(strPass)) {
  //     MySnackBar.errorSnack("Error", "Password must contain:\n• 1 uppercase\n• 1 lowercase\n• 1 special symbol\n• 2 digits");
  //     return;
  //   }
  //
  //   await insertLoginUser(strEmail, strPass);
  //   fetchLoginData(); // refresh data list
  //   MySnackBar.successSnack("Success", "Login Info Saved");
  // }

  Future<void> insertLoginUser(String email, String password) async {
    await _db.insert(
      'login',
      {
        'email': email,
        'password': password,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> fetchLoginData() async {
    List<Map<String, dynamic>> result = await _db.query('login');
    loginList.value = result;
  }
}