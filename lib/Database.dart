import 'package:advanced_todo_app/AdvancedTodoScreen.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class TodoDatabase {
  Future<Database> createDB() async {
    Database db = await openDatabase(
      join(await getDatabasesPath(), "AdvancedDB.db"),
      version: 1,
      onCreate: (db, version) {
        db.execute(
          "CREATE TABLE Todo(id INTEGER PRIMARY KEY, title TEXT,description TEXT,date TEXT)",
        );
      },
    );
    return db;
  }

  Future<List<Map>> getTodoData() async {
    Database localDB = await createDB();
    List<Map> list = await localDB.query("Todo");
    return list;
  }

  void insertTodoData(Map<String, dynamic> obj) async {
    Database localDB = await createDB();
    localDB.insert("Todo", obj, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  void updateTodoData(Map<String, dynamic> obj) async {
    Database localDB = await createDB();
    localDB.update("Todo", obj, where: "id=>", whereArgs: [obj['id']]);
  }

  void deleteTodoData(int id) async {
    Database localDB = await createDB();
    localDB.delete("Todo", where: "id=?", whereArgs: ['id']);
  }
}
