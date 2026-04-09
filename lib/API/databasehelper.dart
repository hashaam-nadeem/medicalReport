import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'dart:async';

class DataBaseHelper {
  static DataBaseHelper databaseHelper;
  static Database database;
  var noteTable = "Doctors";
  var id = "id",
      columnId = "colId",
      name = "name",
      departmentName="departmentName",
      email = "email",
      mobile = "phone",
      departmentId = "department_id",
      about = "about",
      priority="priority",
      experience = "experiance_in_years";

  DataBaseHelper.createInstance();
  factory DataBaseHelper() {
    if (databaseHelper == null) {
      databaseHelper = DataBaseHelper.createInstance();
    }
    return databaseHelper;
  }
  Future<Database> initializeDataBase()async
  {
    Directory directory=await getApplicationDocumentsDirectory();
    String path="${directory.path}doctors.db";
   var doctorDatabase= await openDatabase(path,version:1 ,onCreate: createDB);
   return doctorDatabase;
  }
Future<Database> getDatabase()async
{
  if(database==null){
    database=await initializeDataBase();
  }
  return database;
}
  void createDB(Database db, int newVersion) async {
    await db.execute(
        'CREATE TABLE $noteTable($columnId INTEGER PRIMARY KEY AUTOINCREMENT,$id INTEGER,$priority INTEGER,$name TEXT,$departmentName TEXT,$email TEXT,$mobile TEXT,$departmentId INTEGER,$about TEXT,$experience INTEGER)');
  }
  Future<List<Map<String,dynamic>>> getDoctorMapList()async
  {
    Database db=database;
    var result=await db.query(noteTable,orderBy: "$id ASC");
    return result;
  }
  insertDoctorData(Map<String,dynamic> value)async
  {
    Database db=database;
    var result=await db.insert(noteTable,value);
    return result;
  }
  deleteDoctor(var id)async
  {
    Database db=database;
    var result=await db.delete(noteTable,where: "$id==id");
    return result;
  }
}
