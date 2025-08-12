import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class ServiceDb extends GetxService{

  Future<Database> createDbObject()async{

    // Get a location using getDatabasesPath
    var databasesPath = await getDatabasesPath();
    String path = join(databasesPath, 'Mangement.db');

    Database db = await databaseFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) {
          db.execute(
            "CREATE TABLE login(uid INTEGER PRIMARY KEY AUTOINCREMENT,email TEXT,password TEXT) ",
          );
        },
      ),
    );
    return db;
  }
}


