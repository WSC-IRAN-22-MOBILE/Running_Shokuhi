import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';


class DBHelper {
  Database? _db;
  Future<Database> openDB() async {
    if(_db != null) return _db!;
    String dbPath = join(await getDatabasesPath() , "TodoDB.db");
    _db = await openDatabase(dbPath);
    return _db!;
  }




  Future<int> InsertTask(Map<String , dynamic> task) async {
    final db = await openDB();
    return await db.insert("Tasker", task);
  }


  Future<List<Map<String , dynamic>>> getTask() async {
    final db = await openDB();
    return await db.query('Tasker' , orderBy: "id DESC");
  }

  Future<int> deleteTaskById(int id) async {
    final db = await openDB();
    return await db.delete("Tasker" , where: "id = ?" , whereArgs: [id],);
  }

  Future<int> updateTask(int id , Map<String , dynamic> task) async {
    final db = await openDB();
    return await db.update("Tasker", task , where: "id = ?" , whereArgs: [id]);
  }



}