import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite/sqlite_api.dart';

class DbHelper {
   // Create database
   Future<Database> openDB()async{
    final path = await join(await getDatabasesPath(),'note3.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
              """
                CREATE TABLE note3 ( 
                  id INTEGER PRIMARY KEY AUTOINCREMENT,
                  title TEXT,
                  description TEXT,
                  category TEXT)
              """);
      },
    );
  }

  // Insert Data to DB
  Future<int> insert(String title,String description,String category) async{
    final db = await openDB();
    return db.insert('note3', {'title':title,'description':description,'category':category});
  }
  // Select
  Future<List<Map<String,dynamic>>> getData()async{
    final db = await openDB();
    return db.query('note3');
  }
  // Delete
  Future<int> deleteNote(int id)async{
    final db = await openDB();
    return db.delete('note3',where: 'id=?',whereArgs: [id]);
  }
  // Update
  Future<int> updateNote(int id,String title,String description,String category)async{
    final db = await openDB();
    return db.update('note3', where: 'id=?',whereArgs: [id],{'title':title,'description':description,'category':category});
  }
}