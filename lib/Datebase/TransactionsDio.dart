import 'package:sqflite/sqflite.dart';

insertIntoTransactionsDB(transactionsId, status, type) async {
  var database = await openDatabase('db.db');
  var res = await database.rawQuery(
      "SELECT * FROM transactions WHERE transactionsId LIKE '%$transactionsId%';");
  if (res.isEmpty) {
    // Insert some records in a transaction
    await database.transaction((txn) async {
      await txn.rawInsert('INSERT INTO transactions(transactionsId, status, type) VALUES(?,?,?)', [
        transactionsId,
        status,
        type
      ]);
    }).then((value) {
      getFromTransactionsDB();
    });
  } else {
    updateFromTransactionsDB(transactionsId, status);
  }
}

updateFromTransactionsDB(transactionsId, status) async {
  var database = await openDatabase('db.db');
  await database.rawUpdate('UPDATE transactions SET status = ?  WHERE transactionsId = ?',
      [status, transactionsId]);

  var items = await database.rawQuery('SELECT * FROM transactions');
  print(items);
}

getFromTransactionsDB() async {
  var database = await openDatabase('db.db');
  var items = await database.rawQuery('SELECT * FROM transactions');
  print(items);
}

deleteFromTransactionsDB(ID) async {
  var database = await openDatabase('db.db');
  await database
      .rawDelete('DELETE FROM transactions WHERE transactionsId =?',[ID]);
  getFromTransactionsDB();
}
