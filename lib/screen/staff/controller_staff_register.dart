import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:team_4/screen/commons/my_snackbar.dart';

class ControllerStaffRegister extends GetxController {
  late TextEditingController textEditingControllerUserId;
  late TextEditingController textEditingControllerPasswd;
  late TextEditingController textEditingControllerCheckIn;
  late TextEditingController textEditingControllerCheckOut;

  @override
  void onInit() {
    textEditingControllerUserId = TextEditingController();
    textEditingControllerPasswd = TextEditingController();
    textEditingControllerPasswd = TextEditingController();
     textEditingControllerCheckIn= TextEditingController();
     textEditingControllerCheckOut=TextEditingController();

    // TODO: implement onInit
    super.onInit();
  }

  void registerUser() {
    String strUserId = textEditingControllerUserId.text.trim();
    if (strUserId.isEmpty) {
      MySnackBar.errorSnack("Error", "Enter Your First Name");
      return;
    } if (!RegExp(r'^[a-zA-Z]+$').hasMatch(strUserId)) {
      MySnackBar.errorSnack("Error", "First Name must contain alphabets only");
      return;

    }




    String strPasswd = textEditingControllerPasswd.text.trim();
    if (strPasswd.isEmpty) {
      MySnackBar.errorSnack("Error", "Enter Your Password");
      return;
    } if (!RegExp(
      r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d.*\d)(?=.*[!@#\$%^&*(),.?":{}|<>]).{8,}$',
    ).hasMatch(strPasswd)) {
      MySnackBar.errorSnack(
        "Error","Password must contain:• 1 uppercase, 4 lowercase, 1 special symbol, 2 digits",
      );
      return;
    }

    String strCheckIN = textEditingControllerCheckIn.text.trim();
    if (strCheckIN.isEmpty) {
      MySnackBar.errorSnack("Error", "Please Enter Check In Time ");
      return;
    }

    String strCheckOut = textEditingControllerCheckOut.text.trim();
    if (strCheckOut.isEmpty) {
      MySnackBar.errorSnack("Error", "Please Enter Check Out Time");
      return;
    }

    // Proceed with registration logic
  }
}
