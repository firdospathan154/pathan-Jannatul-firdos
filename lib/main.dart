import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:team_4/screen/login/activity_login.dart';
import 'package:team_4/screen/staff/activity_staff_list.dart';
import 'package:team_4/screen/staff/activity_staff_register.dart';
import 'package:team_4/services/service.db.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory=databaseFactoryFfi;
  // await initSingletone();
  runApp(const MyApp());
}
Future<void>initSingleton()async{
  // await Get.putAsync(()=>ServiceDb().createDbObject);
}

class MyApp extends StatelessWidget  {

  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: ActivityLogin(

      ),
    );
  }
}
