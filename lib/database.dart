import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class TodoDatabse {

  // CREATE DATABASE

  Future<Database> createDb() async {
    Database db = await openDatabase(
      join(await getDatabasesPath(), "TodoDB.db"),
      version: 1,
      onCreate: (db, version) {
        db.execute('''
        Create Table Todo(
        id INTEGER PRIMARY KEY AUTOINCREMENT, 
        title TEXT, 
        description TEXT, 
        date TEXT)
        ''');
      },
    );
    return db;
  }

  // GET Data 

  Future<List<Map>> getTodoItems() async {
    Database localdb = await createDb();
    List<Map> list = await localdb.query("Todo");
    return list;
  }

  // ADD Data

  void insertTodoItem(Map<String, dynamic> obj) async {
    Database localdb = await createDb();
    await localdb.insert("Todo", obj,
    conflictAlgorithm: ConflictAlgorithm.replace);
  }

  // Update Data

  void updateTodoItem(Map<String, dynamic> obj) async {
    Database localdb = await createDb();
    await localdb.update("Todo", obj, where: "id=?", whereArgs: [obj['id']]);
  }

  // Delete Database Row
  
  void deleteTodoItme(int index) async {
    Database localdb = await createDb();
    localdb.delete("Todo", where: "id=?", whereArgs: [index]);
  }
}
