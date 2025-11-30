import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DataMSanager{
  //Singleton class
  DataMSanager._();

  static final DataMSanager getInstance = DataMSanager._();
  static final String NOTE_TBL="note";
  static final String SNO_CLM="sno";
  static final String TITLE_CLM="title";
  static final String DESCR_CLM="description";

  //db open (path -> exits then open else db create

  Database? myDB;

  Future<Database> getDB()async{
    myDB??=await openDB();
    return myDB!;
    /*if (myDB!=null){
      return myDB!;
    }
    else{
      myDB=await openDB();
      return myDB!;
    }*/
  }
  Future<Database> openDB() async{
    Directory appDir= await getApplicationCacheDirectory();
    String dbPath=join(appDir.path,"noteDB.db");
    return await openDatabase(dbPath, onCreate: (db, version){
      //create table
      db.execute("create table $NOTE_TBL ( $SNO_CLM integer primary key autoincrement, $TITLE_CLM text, $DESCR_CLM text)");
    }, version: 1);

  }
  //insert data in database
  Future<bool> addNote({required String title, required String description})async{
    var db=await getDB();
    int rowsAffected=await db.insert(NOTE_TBL, {TITLE_CLM:title, DESCR_CLM:description});
    return rowsAffected>0;
  }
  //fetch data from database
  Future<List<Map<String, dynamic>>> getAllNotes() async{
    var db= await openDB();
    //select * from note_tbl
    List<Map<String,dynamic>>myData=await db.query(NOTE_TBL);
    return myData;
  }

  //update
Future<bool> updateNote({required String title, required String description, required int sno}) async{
    var db=await getDB();
    int rowsAffect= await db.update(NOTE_TBL, {TITLE_CLM:title, DESCR_CLM:description},where: '$SNO_CLM = $sno');
    return rowsAffect>0;
}
//delete
Future<bool> deleteNote({required int sno})async{
    var db=await getDB();
    int rowsAffect= await db.delete(NOTE_TBL,where: "$SNO_CLM = ?",whereArgs: ['$sno']);
    return rowsAffect>0;
}
}