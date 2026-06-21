import 'dart:io';
import 'package:flutter_not_sepeti/model/category.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_not_sepeti/model/notlar.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper _databaseHelper=DatabaseHelper._internal(); //(O fonksiyonu çağırıp çalışan bir nesne üretme işlemidir)
  factory DatabaseHelper()=> _databaseHelper;

  DatabaseHelper._internal(); //(Bir fonksiyon tanımıdır)
 /*
 * Dart dilinde bir sınıftan nesne üretmek için mutlaka bir yapıcı metoda
 * (constructor) ihtiyaç vardır. Eğer biz kendi özel yapıcımızı yazmazsak,
 * Dart arka planda gizlice DatabaseHelper() adında herkese açık bir yapıcı tanımlar.
 * sınıfın dışından hiç kimsenin erişemeyeceği, tamamen gizli (private) bir constructor
 * tanımlıyorum.Bu fonksiyonun içi boş olduğu için tek başına bir şey başlatmaz;
 * sadece yukarıdaki static final DatabaseHelper _instance = DatabaseHelper._internal();
 * satırının hata vermeden DatabaseHelper nesnesini oluşturabilmesi için kapıyı aralar.*/
  static Database? _db;

  Future<Database> get db async{
    if(_db!=null) return _db!;
    _db=await _initialization();
    return _db!;
  }

  Future<Database> _initialization() async {
    var databasesPath = await getDatabasesPath();
    var path = join(databasesPath, "notlar.db");

// Check if the database exists
    var exists = await databaseExists(path);

    if (!exists) {
      // Should happen only the first time you launch your application
      print("Creating new copy from asset");

      // Make sure the parent directory exists
      try {
        await Directory(dirname(path)).create(recursive: true);
      } catch (_) {}

      // Copy from asset
      ByteData data = await rootBundle.load(join("assets", "notlar.db"));
      List<int> bytes = data.buffer.asUint8List();

      // Write and flush the bytes written
      await File(path).writeAsBytes(bytes, flush: true);

    } else {
      print("Opening existing database");
    }
// open the database
    return await openDatabase(path, readOnly: false);
  }

  Future<List<Map<String, dynamic>>>getCategories() async{
    var database=await db;
    var result=await database.query("category");
    return result;
  }

  Future<int> addCategory(Categories category) async{
    var database=await db;
    var result=await database.insert("category", category.toMap());
    return result;
  }

  Future<int> updateCategory(Categories category) async{
    var database=await db;
    var result=database.update("category", category.toMap(),where: "categoryId = ?", whereArgs: [category.categoryId]);
    return result;
  }

  Future<int> deleteCategory(int categoryId) async{
    var database=await db;
    var result=database.delete("category",where: "categoryId = ?",whereArgs: [categoryId]);
    return result;
  }

  Future<List<Map<String, dynamic>>>getNotes() async{
    var database=await db;
    var result=await database.query("note_table",orderBy: "notId DESC");
    return result;
  }

  Future<int> addNotes(Note note) async{
    var database=await db;
    var result=await database.insert("note_table", note.toMap());
    return result;
  }

  Future<int> updateNotes(Note note) async{
    var database=await db;
    var result=database.update("note_table", note.toMap(),where: "notId = ?", whereArgs: [note.notId]);
    return result;
  }

  Future<int> deleteNotes(int notId) async{
    var database=await db;
    var result=database.delete("note_table",where: "notId = ?",whereArgs: [notId]);
    return result;
  }




}