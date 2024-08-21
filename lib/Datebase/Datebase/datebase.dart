import 'dart:async';

import 'package:floor/floor.dart';
import 'package:mogapayment/Datebase/Dao/CategoryDao.dart';
import 'package:mogapayment/Datebase/Dao/ParameterDao.dart';
import 'package:mogapayment/Datebase/Dao/ProviderDao.dart';
import 'package:mogapayment/Datebase/Dao/ServiceDao.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:mogapayment/Datebase/Entity/Category.dart';
import 'package:mogapayment/Datebase/Entity/Parameter.dart';
import 'package:mogapayment/Datebase/Entity/Provider.dart';
import 'package:mogapayment/Datebase/Entity/Service.dart';

part 'datebase.g.dart';

@Database(version: 2, entities: [Category, Provider, Service, Parameter])
abstract class AppDatabase extends FloorDatabase {
  CategoryDao get categoryDao;

  ProviderDao get providerDao;

  ServiceDao get serviceDao;

  ParameterDao get parameterDao;



}



